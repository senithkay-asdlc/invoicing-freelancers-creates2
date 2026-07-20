// Invoicing tool — freelancer-facing SPA, six screens, desktop

screen Dashboard "Freelancer sees outstanding balance, paid totals, and overdue invoices at a glance"
  navbar "Invoicely | Dashboard | Invoices | Clients | Settings"
  sidebar "Dashboard | Invoices | Clients | Settings"
  row
    heading "Good morning — here's where things stand"
    right
    search "Search invoices or clients"
  row
    card "Outstanding | $4,230.00 | across 6 unpaid invoices"
    card "Paid this month | $2,100.00 | 4 invoices settled"
    card "Overdue | 2 | need follow-up"
  row
    heading "Recent invoices"
    right
    button "New invoice" primary -> NewInvoice
  table "Invoice # | Client | Status | Due | Total" -> InvoiceDetail
    row "INV-1042 | Acme Studio | Sent | Jun 14 | $1,200.00"
    row "INV-1041 | Acme Studio | Overdue | May 30 | $860.00"
    row "INV-1040 | Nomad Coffee | Paid | May 20 | $430.00"

screen InvoiceList "Freelancer browses, filters, and searches all invoices"
  navbar "Invoicely | Dashboard | Invoices | Clients | Settings"
  sidebar "Dashboard | Invoices | Clients | Settings"
  row
    heading "Invoices"
    right
    select "Client: All clients"
    button "New invoice" primary -> NewInvoice
  tabs "All (26) | Draft (3) | Sent (8) | Partially paid (2) | Paid (11) | Overdue (2)"
  table "Invoice # | Client | Status | Issue date | Due date | Total" -> InvoiceDetail
    row "INV-1042 | Acme Studio | Sent | Jun 1 | Jun 14 | $1,200.00"
    row "INV-1041 | Acme Studio | Overdue | May 16 | May 30 | $860.00"
    row "INV-1039 | Nomad Coffee | Draft | May 12 | May 26 | $520.00"

screen NewInvoice "Freelancer creates a new invoice with line items for a client"
  navbar "Invoicely | Dashboard | Invoices | Clients | Settings"
  sidebar "Dashboard | Invoices | Clients | Settings"
  breadcrumb "Invoices / New invoice"
  heading "New Invoice"
  row
    select "Client: Acme Studio"
    input "Invoice #: INV-1043"
  row
    input "Issue date: 2024-06-01"
    input "Due date: 2024-06-15"
  heading "Line items"
  table "Description | Quantity | Unit price | Line total"
    row "Website redesign | 1 | 1200.00 | 1200.00"
    row "Logo revisions | 3 | 50.00 | 150.00"
  button "Add line item"
  row
    select "Tax rate: 8%"
    right
    text "Subtotal: $1,350.00  Tax: $108.00  Total: $1,458.00"
  textarea "Notes / payment terms"
  row
    right
    button "Save as draft"
    button "Save & send" primary -> InvoiceDetail

screen InvoiceDetail "Freelancer reviews an invoice, tracks payments, and exports a PDF"
  navbar "Invoicely | Dashboard | Invoices | Clients | Settings"
  sidebar "Dashboard | Invoices | Clients | Settings"
  breadcrumb "Invoices / INV-1042"
  row
    heading "INV-1042 — Acme Studio"
    badge "Sent" info
  text "Issue date: Jun 1  ·  Due date: Jun 14  ·  Total: $1,458.00"
  split 60/40
    left
      heading "Line items"
      table "Description | Quantity | Unit price | Line total"
        row "Website redesign | 1 | 1200.00 | 1200.00"
        row "Logo revisions | 3 | 50.00 | 150.00"
      text "Subtotal: $1,350.00  Tax: $108.00  Total: $1,458.00"
      row
        right
        button "Duplicate"
        button "Download PDF" primary
    right
      card "Payment status"
        progress "0%" warning
        text "Balance due: $1,458.00 of $1,458.00"
        button "Record payment" primary -> RecordPayment
      heading "Payment history"
      text "No payments recorded yet"

screen RecordPayment "Freelancer records a payment received against an invoice"
  navbar "Invoicely | Dashboard | Invoices | Clients | Settings"
  sidebar "Dashboard | Invoices | Clients | Settings"
  breadcrumb "Invoices / INV-1042 / Record payment"
  heading "Record Payment — INV-1042"
  row
    input "Amount: 1458.00"
    input "Date received: 2024-06-10"
  select "Method: Bank transfer"
  textarea "Notes (optional)"
  row
    right
    button "Cancel"
    button "Save payment" primary -> InvoiceDetail

screen Clients "Freelancer manages the list of clients they invoice"
  navbar "Invoicely | Dashboard | Invoices | Clients | Settings"
  sidebar "Dashboard | Invoices | Clients | Settings"
  row
    heading "Clients"
    right
    search "Search clients"
    button "New client" primary
  table "Name | Email | Phone | Invoices"
    row "Acme Studio | billing@acmestudio.com | (555) 010-2231 | 12"
    row "Nomad Coffee | hello@nomadcoffee.com | (555) 040-7788 | 6"

screen Settings "Freelancer configures their business profile used on invoices and PDFs"
  navbar "Invoicely | Dashboard | Invoices | Clients | Settings"
  sidebar "Dashboard | Invoices | Clients | Settings"
  heading "Business Profile"
  image "Logo"
  row
    input "Business name: Jordan Rivera Design"
    input "Email: jordan@riveradesign.co"
  row
    input "Phone: (555) 019-4432"
    input "Default currency: USD"
  input "Address: 210 Maple St, Austin, TX"
  input "Default tax rate: 8%"
  row
    right
    button "Cancel"
    button "Save profile" primary
