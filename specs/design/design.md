# Design: Freelancer Invoicing Tool

## 1. Overview

A self-service invoicing tool for an individual freelancer. A signed-in
freelancer manages their clients, creates and sends invoices with
itemized line items, records payments against those invoices, tracks
each invoice's payment status, and exports any invoice as a PDF. The
system is built as one browser-based single-page application backed by
one API service; the API owns all persistence and PDF generation.

## 2. Components

- **invoice-webapp** (`web-application`) — the freelancer-facing SPA:
sign-in, client management, invoice creation/editing, payment
recording, dashboard, and triggering PDF downloads.
- **invoice-api** (`service`) — the single backend API: owns clients,
invoices, line items, and payments; computes totals and payment
status; generates invoice PDFs; enforces per-freelancer data
isolation.

Both components deploy and evolve independently: the SPA is a pure
presentation layer while the API owns all business rules, calculation,
persistence, and PDF rendering — there is no other axis (technology,
scaling profile, or lifecycle) in the requirements that justifies
further splitting.

## 3. Capabilities

### invoice-webapp

- Sign in / sign out via the platform identity provider (FR-1, FR-3).
- Client list, create, view/edit, delete with a warning when the client
has invoices (FR-4–FR-7).
- Invoice list with filtering by client/status and search by invoice
number or client name (FR-25, FR-26).
- Invoice editor: line items, tax rate, invoice number/dates, notes,
save-as-draft, edit while draft, mark as sent, duplicate, delete
draft / void sent (FR-8–FR-17).
- Payment recording UI: add/edit/delete a payment against an invoice,
view payment history, see live payment status (FR-18–FR-23).
- Dashboard: outstanding balance, total paid, overdue count (FR-24).
- PDF export/download button on any invoice (FR-27, FR-29).
- Business profile settings screen (FR-30).

### invoice-api

- Auth-scoped CRUD for clients, scoped to the signed-in freelancer
(FR-2, FR-4–FR-7).
- Invoice CRUD with draft/sent lifecycle, sequential invoice numbering,
line items, server-side subtotal/tax/total calculation, duplication,
and deletion/void rules (FR-8–FR-17).
- Payment CRUD, partial-payment aggregation, automatic payment-status
and overdue derivation (FR-18–FR-23).
- Dashboard summary and invoice list/search/filter endpoints (FR-24–FR-26).
- PDF generation for a given invoice, combining business profile,
client, line items, and totals (FR-27–FR-29).
- Business profile CRUD (FR-30).

## 4. Data model

- **Freelancer** — id (= platform user id), business name, address,
email, phone, logo URL, default currency, default tax rate.
- **Client** — id, freelancerId, name, email, billingAddress, phone
(optional).
- **Invoice** — id, freelancerId, clientId, invoiceNumber, status
(draft | sent | paid | partially\_paid | overdue | void), issueDate,
dueDate, taxRate, subtotal, taxAmount, total, amountPaid,
balanceDue, notes, createdAt, updatedAt.
- **InvoiceLineItem** — id, invoiceId, description, quantity, unitPrice,
lineTotal.
- **Payment** — id, invoiceId, amount, paidOn, method (bank\_transfer |
cash | check | other), notes.

Relationships: Freelancer 1—\* Client; Freelancer 1—\* Invoice; Client
1—\* Invoice; Invoice 1—\* InvoiceLineItem; Invoice 1—\* Payment.

## 5. Roles &amp; access

- **Freelancer** — the sole role. Every client, invoice, line item,
and payment is scoped to the owning freelancer's identity
(`X-User-Id`); a freelancer can never read or modify another
freelancer's data.

## 6. Interactions

- `invoice-webapp` → `invoice-api`: all data operations (clients,
invoices, payments, dashboard, PDF export, business profile) over
the managed HTTP API.
- `invoice-webapp` → Thunder Auth (`user-auth`, east): OIDC
Authorization Code + PKCE sign-in/sign-out.
- `invoice-api` → Thunder Auth (`user-auth`, east): the platform
gateway validates the caller's JWT against Thunder and injects
`X-User-Id` on every request; `invoice-api` never talks to Thunder
directly.

## 7. Data flow

1. **Sign in**: the freelancer opens `invoice-webapp`, is redirected to
 Thunder for OIDC sign-in, and returns with a session; the SPA
 attaches the resulting access token to every `invoice-api` call.
2. **Client &amp; invoice creation**: the freelancer adds a client, then
 creates an invoice against that client with one or more line items;
 `invoice-api` computes subtotal/tax/total and persists the invoice
 as `draft`.
3. **Send**: the freelancer marks the invoice `sent`; `invoice-api`
 locks its financial fields and it becomes visible as unpaid on the
 dashboard/invoice list.
4. **Payment**: the freelancer records a payment (full or partial);
 `invoice-api` recomputes `amountPaid`/`balanceDue` and the derived
 status (`partially_paid`, `paid`), and flags `overdue` automatically
 once `dueDate` passes with a positive balance.
5. **Export**: the freelancer requests a PDF for any invoice;
 `invoice-api` renders business profile, client, line items, totals,
 and current status into a PDF the SPA downloads.