# SAP Master Data Quality Cockpit (ABAP Cloud · RAP)

A Fiori application for **SAP S/4HANA Cloud Public Edition** that automatically detects master data quality issues (customers, suppliers, products) and lets the team track their resolution.

Built entirely with the **ABAP Cloud** development model: CDS view entities, the ABAP RESTful Application Programming Model (RAP), Fiori Elements and OData V4. It only uses SAP **released APIs**, so it is **Clean Core** compliant and upgrade-stable.

> **Türkçe özet:** S/4HANA Public Cloud'daki ana veride eksik ve hatalı kayıtları (vergi numarası, banka bilgisi, malzeme grubu vb.) otomatik bulan ve düzeltilmelerini takip eden bir Fiori uygulaması. Tamamen ABAP Cloud, CDS ve RAP ile geliştirildi.

---

## Why?

Most go-live and hypercare issues are caused by incomplete or invalid master data: a customer without a valid tax number cannot be invoiced, a supplier without bank details cannot be paid. These problems usually surface only when a user is already processing a transaction.

This cockpit finds them **before** they cause problems and makes sure each finding has an owner.

## Features

**Check overview**
- All checks with their number of findings, severity and a hint on how to fix them
- Colour coding: red (high severity), orange (medium), green (no findings)
- Drill-down to the affected records

**Finding tracking (RAP)**
- Lifecycle: `New → In Progress → Fixed` or `Out of Scope`
- **Assign to me** – takes ownership of a finding (only enabled for new findings)
- **Out of scope** – marks false positives; a note is mandatory (validation)
- **Add note** – documents the analysis
- Findings are closed **automatically** once the underlying data has been corrected

**Checks included**

| ID  | Object   | Check                                              | Severity |
|-----|----------|----------------------------------------------------|----------|
| C01 | Customer | No tax number                                      | High     |
| C02 | Customer | Invalid Turkish tax number (VKN 10 / TCKN 11 digits) | High     |
| S01 | Supplier | No bank details                                    | High     |
| P01 | Product  | Product group missing                              | Medium   |
| P02 | Product  | Base unit of measure missing                       | Medium   |

## Architecture

```
┌───────────────────────────────────────────────────────────────┐
│ Fiori Elements (OData V4)                                     │
│   Check overview app            Finding tracking app          │
├───────────────────────────────────────────────────────────────┤
│ Service      ZUI_MDQ / ZUI_MDQ_O4   ZUI_MDQ_FIND / _O4        │
├───────────────────────────────────────────────────────────────┤
│ Consumption  ZC_MDQ_CheckSummary    ZC_MDQ_FindTP             │
│              ZC_MDQ_Finding         + projection behavior     │
├───────────────────────────────────────────────────────────────┤
│ Business     ZI_MDQ_CheckSummary    ZR_MDQ_FindTP             │
│ logic        ZI_MDQ_Finding (union) + managed behavior        │
│              check views            ZBP_R_MDQ_FINDTP          │
│                    └──── ZCL_MDQ_SYNC ────→ ZMDQ_FIND          │
├───────────────────────────────────────────────────────────────┤
│ Data         Released SAP views: I_Customer, I_Supplier,      │
│              I_Product, I_BusinessPartnerTaxNumber, ...       │
│              Own tables: ZMDQ_CHECK, ZMDQ_FIND                │
└───────────────────────────────────────────────────────────────┘
```

## Development objects

| Object | Type | Purpose |
|---|---|---|
| `ZI_MDQ_CustNoTax` | CDS view | Customers without a tax number |
| `ZI_MDQ_CustTaxTR` | CDS view | Turkish customers' tax numbers and their length (helper) |
| `ZI_MDQ_CustTaxBadTR` | CDS view | Invalid Turkish tax numbers |
| `ZI_MDQ_SuppNoBank` | CDS view | Suppliers without bank details |
| `ZI_MDQ_ProdIncomplete` | CDS view | Products with missing attributes |
| `ZI_MDQ_Finding` | CDS view | All findings combined (`UNION ALL`) |
| `ZI_MDQ_FindingCount` | CDS view | Number of findings per check |
| `ZI_MDQ_CheckSummary` | CDS view | Check catalog + counts + criticality |
| `ZC_MDQ_CheckSummary`, `ZC_MDQ_Finding` | CDS views | UI layer of the overview app |
| `ZMDQ_CHECK` | Table | Check catalog (texts, severity, fix hints) |
| `ZMDQ_FIND` | Table | Persisted findings with status, owner, note |
| `ZCL_MDQ_SEED_CHECKS` | Class | Fills the check catalog |
| `ZCL_MDQ_SYNC` | Class | Synchronises live findings with the tracking table |
| `ZA_MDQ_NoteParam` | Abstract entity | Action parameter (note) |
| `ZR_MDQ_FindTP` | Root view + behavior | RAP business object (managed) |
| `ZBP_R_MDQ_FINDTP` | Behavior pool | Actions, feature control, validation |
| `ZC_MDQ_FindTP` | Projection + behavior | UI layer of the tracking app |
| `ZUI_MDQ`, `ZUI_MDQ_FIND` | Service definitions | Exposed entities |
| `ZUI_MDQ_O4`, `ZUI_MDQ_FIND_O4` | Service bindings | OData V4 UI services |

## RAP concepts used

- **Managed** business object with a persistent table
- **Internal update** – fields can only be changed through actions
- **Instance actions** with and without parameters (abstract entity)
- **Instance feature control** – actions enabled/disabled depending on status
- **Validation on save** – note mandatory for out-of-scope findings
- **ETag** for optimistic locking
- **EML** (`READ ENTITIES` / `MODIFY ENTITIES ... IN LOCAL MODE`)

## Setup

1. Pull the repository into an ABAP Cloud system (S/4HANA Cloud Public Edition, BTP ABAP Environment or S/4HANA 2022+ with ABAP Cloud) using **abapGit for ADT**.
2. Activate all objects.
3. Run `ZCL_MDQ_SEED_CHECKS` (F9) to fill the check catalog.
4. Run `ZCL_MDQ_SYNC` (F9) to create the initial findings.
5. Publish the service bindings `ZUI_MDQ_O4` and `ZUI_MDQ_FIND_O4` and open the preview.

> The Turkish tax number check assumes the tax type `TR2`. Adjust it in `ZI_MDQ_CustTaxTR` if your system uses a different tax type.

## Limitations and roadmap

- Each check is currently implemented as its own CDS view. For a large number of rules, a **rule engine** (rules maintained in a table and evaluated by a generic class) would scale better. The tracking layer (RAP) is independent of how findings are produced and can be reused as is.
- Run `ZCL_MDQ_SYNC` automatically as an **application job**.
- Authorization checks (CDS access control).
- Move UI annotations into **metadata extensions**.

## Tech stack

ABAP Cloud · CDS View Entities · RAP (managed) · EML · Fiori Elements · OData V4 · SAP S/4HANA Cloud Public Edition

## License

MIT
