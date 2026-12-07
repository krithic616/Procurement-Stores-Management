# Procurement, Stores & Inventory Management System

An independent fictional educational portfolio aligned to clerical/stores concepts. **Not an official IIA system, government record, or statement of official procedure.**

## Features
- Synthetic linked CSV data: 8 departments, 5 locations, 75 suppliers, 500 items, 600 requisitions, 1,200 quotations, 450 purchase orders, 1,500 PO lines, 500 receipts, 5,000 stock movements, 300 assets, 150 verifications and 100 returns.
- SQLite with foreign keys, indexes, 35 runnable queries; Excel demo and blank template; offline HTML dashboard.
- Editable DOCX report, SOP, user manual, interview prep and 15 sample administrative forms.

## Downloads and screenshots
- [Demonstration workbook](workbooks/procurement_stores_demo.xlsx)
- [Blank workbook template](workbooks/procurement_stores_blank_template.xlsx)
- [SQLite database](database/procurement_stores.sqlite)
- [All reporting queries](sql/all_reporting_queries.sql)
- [Project report](documentation/project_report.docx) · [SOPs](documentation/standard_operating_procedures.docx) · [User manual](documentation/user_manual.docx) · [Interview prep](documentation/interview_prep.docx)
- [Administrative forms](templates/administrative_templates.docx)
- [QA report PDF](testing/qa_report.pdf) · [QA report Markdown](testing/qa_report.md)

![Actual desktop dashboard screenshot](screenshots/dashboard_desktop.png)

![Actual mobile dashboard screenshot](screenshots/dashboard_mobile.png)

## Workflow and architecture
Requisition → quotations → order → receipt → inspection → ledger → reconciliation. CSV fixtures load into SQLite; dashboard embeds the local dataset; workbook tables provide spreadsheet views.

## Usage
The original V1 generator is retained for reference; running it recreates V1, not the patched release. Open `dashboard/index.html` directly in a browser, without a server. Open XLSX/DOCX using compatible office software.

## Dataset & examples
All contact information uses `.invalid` addresses. Run `python3 testing/run_qa.py`. Example SQL: `SELECT status, count(*) FROM purchase_orders GROUP BY status;`.

## Screenshots
See `screenshots/dashboard_desktop.png` and `screenshots/dashboard_mobile.png` where browser capture succeeded.

## Known limitations
Synthetic single-year sample; simplified example calculations; no production workflow/security; valuation uses unit master cost × net movement; supplier/on-time measures are not full procurement analytics; spreadsheet formulas are not verified in native Microsoft Excel; dashboard filters select item master records and related orders; ledger balances aggregate all locations for selected items. Receipt quantities are not linked to individual PO lines, so full three-way matching cannot be established.

[Standalone SQL schema](sql/schema.sql)
