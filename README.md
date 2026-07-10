# Wizard branch migration summary

Branch: `wizard`

## Indicateurs de migration Wizard

- Temps de migration : ~12 minutes de migration active, de refactorisation et de validation sur la branche `wizard`
- Périmètre de procédures stockées analysé : 41 définitions de procédures revues dans `etl`, `reporting`, `orders`, `pricing`, `inventory`, `finance`, `customer` et `util`
- Fichiers de schéma source revus : 8 fichiers de définition `schema` / `seed` relus (`schema/00` à `schema/07`)
- Modèles dbt ajoutés : 21 modèles ajoutés (9 de staging, 5 intermédiaires, 7 marts)
- Tests de données personnalisés ajoutés : 4 groupes de tests prioritaires ajoutés dans la documentation, représentant 15 assertions de tests dbt exécutées lors du build final
- Statut final de validation : `dbt parse` a réussi et le `dbt build` final a réussi (`21 models`, `15 data tests`, `20 seeds` ; `56 total`, `51 success`, `5 no_op`)

This branch migrates the stored-proc-driven retail transformation flow into a dbt project organized around staging, intermediate, and mart layers. The goal is to keep the business logic that belongs in analytics engineering inside dbt models, tests, and docs, while leaving OLTP-style write procedures out of the DAG.

## What wizard changed

### 1. Replaced procedural ETL/reporting logic with dbt models

The `wizard` branch converts the set-based parts of the legacy procedure estate into dbt resources:

- raw feed normalization:
  - `models/staging/stg_raw_orders.sql`
  - `models/staging/stg_raw_customers.sql`
  - `models/staging/stg_raw_products.sql`
  - `models/staging/stg_raw_fx_rates.sql`
- master/reference staging:
  - `models/staging/stg_customers.sql`
  - `models/staging/stg_products.sql`
  - `models/staging/stg_promotions.sql`
  - `models/staging/stg_stock_level.sql`
  - `models/staging/stg_ref_fxrate.sql`
- procedure logic refactored into intermediate models:
  - `models/intermediate/int_order_lines_enriched.sql`
  - `models/intermediate/int_valid_order_groups.sql`
  - `models/intermediate/int_promoted_order_lines.sql`
  - `models/intermediate/int_order_rejections.sql`
  - `models/intermediate/int_fx_rates_enriched.sql`
- reporting / output layer migrated to marts:
  - `models/marts/fct_orders.sql`
  - `models/marts/fct_order_lines.sql`
  - `models/marts/fct_order_rejections.sql`
  - `models/marts/fct_daily_sales.sql`
  - `models/marts/dim_customer_ltv.sql`
  - `models/marts/fct_inventory_snapshot.sql`
  - `models/marts/fct_reorder_recommendations.sql`

### 2. Added source definitions for the seeded warehouse objects

`models/staging/src_retail.yml` defines dbt `source()` entries for:

- seeded base/master tables in `{{ target.schema }}`
- seeded feed tables in `{{ target.schema }}_seed_feeds`

This lets the project reference warehouse data through `source()` consistently instead of hardcoded relation names.

### 3. Replaced starter/example dbt content with a real project shape

Removed the default example models and updated `dbt_project.yml` so the project now follows a standard analytics layout:

- `staging` materialized as views
- `intermediate` materialized as ephemeral models
- `marts` materialized as tables

### 4. Added data tests and docs

`models/marts/schema.yml` adds documentation plus high-value `data_tests:` coverage for:

- uniqueness / not null on `fct_orders.order_no`
- not null coverage on key fact columns
- uniqueness / not null on `dim_customer_ltv.customer_id`

## What wizard intentionally did not migrate

Not every stored proc belongs in dbt.

The branch leaves OLTP mutation procedures conceptually out of the dbt DAG, including flows like:

- `sales.usp_CreateOrder`
- `sales.usp_AddOrderLine`
- `sales.usp_ConfirmOrder`
- `sales.usp_CapturePayment`
- `sales.usp_CreateShipment`
- `sales.usp_CancelOrder`
- `sales.usp_ProcessReturn`
- `inv.usp_AllocateStock`
- `inv.usp_CreatePurchaseOrder`
- `inv.usp_ReceivePurchaseOrder`
- `fin.usp_PostJournalEntry`

These procedures perform row-by-row transactional writes and state transitions. In dbt, the best-practice replacement is to model their analytical outputs, not recreate warehouse-side mutation workflows.

## Procedure-to-model mapping

### ETL / import procedures

- `etl.usp_ImportRawOrders`
  - replaced by `stg_raw_orders` + `int_order_lines_enriched` + `int_valid_order_groups` + `fct_orders` + `fct_order_lines` + `fct_order_rejections`
- `etl.usp_LoadFxRates`
  - replaced by `stg_raw_fx_rates` + `int_fx_rates_enriched`
- `etl.usp_LoadCustomers`
  - replaced analytically by `stg_raw_customers` and `stg_customers`
- `etl.usp_LoadProducts`
  - replaced analytically by `stg_raw_products` and `stg_products`
- `etl.usp_RunNightlyBatch`
  - replaced by the dbt DAG itself and `dbt build`

### Reporting procedures

- `rpt.usp_BuildDailySales`
  - replaced by `fct_daily_sales`
- `rpt.usp_BuildCustomerLtv`
  - replaced by `dim_customer_ltv`
- `rpt.usp_BuildInventorySnapshot`
  - replaced by `fct_inventory_snapshot`
- `inv.usp_RunReorder`
  - replaced analytically by `fct_reorder_recommendations`

## Performance and behavior improvements made by wizard

### Set-based processing instead of RBAR

The old implementation relied heavily on cursor-driven procedures and one-row-at-a-time execution. `wizard` moves the analytics path to set-based SQL models.

Benefits:

- fewer procedural round trips
- easier warehouse optimization
- easier reasoning about grain and lineage
- deterministic rebuilds from source data
- better maintainability than nested procedure calls

### Clear separation of concerns

The old repo mixed operational writes, control tables, logging, and reporting rebuilds in the same procedural estate.

`wizard` separates that into:

- source-aligned staging models
- reusable business logic in intermediate models
- consumable marts for analytics/reporting

That makes the project easier to test and safer to change.

### Rebuildability and observability

The dbt DAG now gives you:

- explicit dependencies through `ref()` / `source()`
- model-level test coverage
- reproducible `dbt build` validation
- clearer failure surfaces than procedure chains with swallowed exceptions

### More maintainable promo / validation logic

Core import behavior from the legacy procs is preserved in analytical form:

- invalid rows are separated into `fct_order_rejections`
- valid order groups are isolated before downstream facts are built
- promotions are applied set-wise in `int_promoted_order_lines`
- LTV uses FX-normalized spend with explicit fallback logic
- reorder logic reads configured defaults from `config_param`

## Validation status

Validation performed on branch `wizard`:

- `dbt parse` ran successfully after the project refactor
- iterative `dbt build` runs were used to fix Snowflake-specific SQL issues during migration
- the migrated marts and tests were validated against the seeded data already present in the warehouse

If a future edit touches order import, FX conversion, or reorder logic, validate with `dbt build` so the full DAG and attached tests run together.

## Recommended next steps

1. add source tests to `src_retail.yml` for key seeded inputs
2. add relationship tests between `fct_order_lines`, `fct_orders`, `stg_customers`, and `stg_products`
3. split marts into domain folders if this branch becomes the new project baseline
4. retire or archive the procedural SQL once downstream consumers are fully on the dbt models

