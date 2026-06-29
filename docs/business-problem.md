# Business Problem — Overdue PO Tracker

## Company: Havmor Ice Cream Ltd
## Module: SAP MM (Materials Management)
## Type: Enhancement Proposal

---

## Current Situation (AS-IS)

Havmor manages 200+ Purchase Orders monthly across:
- Raw materials (milk, sugar, cocoa)
- Packaging materials
- Indirect procurement

## Problem Statement

Procurement team has ZERO real-time visibility on overdue POs.

### Pain Points

| # | Problem | Impact |
|---|---|---|
| 1 | No overdue PO alert in SAP | 3-4 hrs/week manual effort |
| 2 | Buyer uses static ME2M report | No filtering by delay/vendor |
| 3 | Delivery date changes not tracked | KSOX audit risk |
| 4 | No vendor delay history | Cannot identify bad vendors |
| 5 | No escalation to Purchase Head | Zero visibility at management level |

## Proposed Solution (TO-BE)

Build CDS View on EKKO/EKPO/EKET tables.
Expose as Fiori tile on launchpad.
Procurement team sees all overdue POs in real time.

## Expected Business Benefit

- Save 3-4 hours/week per buyer
- 100% KSOX audit compliance
- Vendor performance tracking enabled
- Zero manual follow-up calls
