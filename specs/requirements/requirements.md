# Requirements Specification: Freelancer Invoicing Tool

## 1. Overview

This document specifies the requirements for an invoicing tool designed for
freelancers and independent contractors. The system allows a freelancer to
manage clients, create and send professional invoices, track the payment
status of those invoices, and export invoices as PDF documents.

## 2. Purpose and Scope

The purpose of this system is to give an individual freelancer a simple,
self-service tool to:

- Manage a list of clients they invoice.
- Create, edit, and send invoices for work performed.
- Track whether invoices are paid, unpaid, overdue, or partially paid.
- Record payments received against invoices.
- Export any invoice as a PDF for sending to a client or for record keeping.

Out of scope for this specification:

- Direct integration with payment processors (e.g., Stripe, PayPal) to
actually collect money online. Payments are recorded manually by the user.
- Multi-tenant accounting/bookkeeping features (e.g., tax filing, payroll).
- Team/multi-user collaboration on a single account (each account belongs to
one freelancer).

## 3. Actors

- **Freelancer (User)**: The primary and only actor. A registered, authenticated
user of the system who owns clients, invoices, and payment records.

## 4. Functional Requirements

### 4.1 Account &amp; Authentication

- FR-1: The system shall allow a freelancer to sign up and log in securely.
- FR-2: The system shall ensure each freelancer can only see and manage their
own clients, invoices, and payments.
- FR-3: The system shall allow a freelancer to log out of the application.

### 4.2 Client Management

- FR-4: The system shall allow a freelancer to create a client record with at
least: name, email address, billing address, and optional phone number.
- FR-5: The system shall allow a freelancer to view a list of all their
clients.
- FR-6: The system shall allow a freelancer to view, edit, and delete an
individual client's details.
- FR-7: The system shall prevent deletion of a client that has associated
invoices, or shall warn the freelancer before deleting such a client.

### 4.3 Invoice Creation

- FR-8: The system shall allow a freelancer to create a new invoice
associated with one client.
- FR-9: An invoice shall support multiple line items, each with a
description, quantity, unit price, and computed line total.
- FR-10: The system shall automatically calculate the invoice subtotal, tax
(configurable rate, optional), and total amount due based on line items.
- FR-11: The system shall allow a freelancer to set an invoice number (with
auto-generated sequential default), issue date, and due date.
- FR-12: The system shall allow a freelancer to add notes/terms to an
invoice (e.g., payment instructions).
- FR-13: The system shall allow a freelancer to save an invoice as a draft
before finalizing/sending it.
- FR-14: The system shall allow a freelancer to edit an invoice while it is
in draft status.
- FR-15: The system shall allow a freelancer to mark a draft invoice as
"sent," after which core financial details (line items, totals) become
read-only to preserve invoice integrity.
- FR-16: The system shall allow a freelancer to duplicate an existing invoice
to quickly create a similar one.
- FR-17: The system shall allow a freelancer to delete a draft invoice. Sent
invoices may instead be voided/cancelled rather than deleted.

### 4.4 Payment Tracking

- FR-18: The system shall allow a freelancer to record a payment against an
invoice, including amount, date received, and payment method (e.g., bank
transfer, cash, check, other).
- FR-19: The system shall support partial payments, tracking the cumulative
amount paid versus the total amount due for an invoice.
- FR-20: The system shall automatically compute and display an invoice's
payment status: Draft, Sent/Unpaid, Partially Paid, Paid, or Overdue.
- FR-21: The system shall automatically flag an invoice as "Overdue" when its
due date has passed and the outstanding balance is greater than zero.
- FR-22: The system shall allow a freelancer to view a history of all
payments recorded against a specific invoice.
- FR-23: The system shall allow a freelancer to edit or delete a mistakenly
recorded payment.

### 4.5 Dashboard &amp; Reporting

- FR-24: The system shall provide a dashboard summarizing total outstanding
balance, total paid (e.g., this month/year), and count of overdue invoices.
- FR-25: The system shall allow a freelancer to view a list of all invoices,
filterable by client and by status (draft, sent, partially paid, paid,
overdue).
- FR-26: The system shall allow a freelancer to search invoices by invoice
number or client name.

### 4.6 PDF Export

- FR-27: The system shall allow a freelancer to export any invoice as a PDF
document.
- FR-28: The exported PDF shall include the freelancer's business details
(name, address, contact info, optional logo), the client's billing details,
invoice number, issue/due dates, line items, subtotal, tax, total due, any
notes/terms, and current payment status.
- FR-29: The system shall allow a freelancer to download the generated PDF
file to their device.

### 4.7 Freelancer Business Profile

- FR-30: The system shall allow a freelancer to configure their business
profile: business/freelancer name, address, email, phone, logo, default
currency, and default tax rate, used to populate new invoices and PDFs.

## 5. Non-Functional Requirements

- NFR-1 (Security): All freelancer data shall be isolated per account; one
freelancer must never be able to access another freelancer's clients,
invoices, or payments.
- NFR-2 (Data Integrity): Financial calculations (subtotal, tax, total,
balance due) shall be accurate to two decimal places and consistent
between the UI, stored data, and exported PDF.
- NFR-3 (Availability): The system should be available for use at any time,
with reasonable uptime expectations for a small business tool.
- NFR-4 (Performance): Common actions (creating an invoice, recording a
payment, generating a PDF) should complete within a few seconds under
normal load.
- NFR-5 (Usability): The interface shall be usable by non-technical
freelancers without accounting expertise, with clear labeling of invoice
statuses and totals.
- NFR-6 (Data Retention): Invoice and payment records shall be retained
indefinitely unless explicitly deleted by the freelancer, to support
historical reporting and tax record-keeping.
- NFR-7 (Portability): PDF exports shall be a standard, widely-readable PDF
format that renders consistently across common PDF viewers.

## 6. Data Entities (Conceptual)

- **Freelancer**: account/profile information for the authenticated user.
- **Client**: a customer of the freelancer who receives invoices.
- **Invoice**: a billing document tied to one client, containing line items,
dates, status, and totals.
- **Invoice Line Item**: a single billable item within an invoice.
- **Payment**: a record of money received against a specific invoice.

## 7. Success Criteria

- A freelancer can, without external help, sign up, add a client, create an
invoice with multiple line items, send it, record a payment, see the
invoice status update accordingly, and export a correct PDF of the
invoice.
- Invoice totals and payment statuses shown in the dashboard, invoice list,
and PDF are always consistent with one another.

