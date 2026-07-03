-- created_at: 2026-07-03T14:10:50.051858132+00:00
-- finished_at: 2026-07-03T14:10:51.244343376+00:00
-- elapsed: 1.2s
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c57672-0a0c-77a0-0004-7d833c118b1a
-- desc: execute adapter call
show terse schemas in database analytics
    limit 10000
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:51.247049855+00:00
-- finished_at: 2026-07-03T14:10:51.872200656+00:00
-- elapsed: 625ms
-- outcome: success
-- dialect: snowflake
-- node_id: seed.my_new_project.customer
-- query_id: 01c57672-0a0c-7c3c-0004-7d833c11d3de
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "ANALYTICS"."DBT_MDIJOUX_STORED_PROC" LIMIT 10000;
-- created_at: 2026-07-03T14:10:51.874828218+00:00
-- finished_at: 2026-07-03T14:10:52.064797260+00:00
-- elapsed: 189ms
-- outcome: success
-- dialect: snowflake
-- node_id: seed.my_new_project.customer
-- query_id: 01c57672-0a0c-7d4b-0004-7d833c11f0d2
-- desc: add_query adapter call
BEGIN;
-- created_at: 2026-07-03T14:10:52.066853554+00:00
-- finished_at: 2026-07-03T14:10:52.696401999+00:00
-- elapsed: 629ms
-- outcome: success
-- dialect: snowflake
-- node_id: seed.my_new_project.customer
-- query_id: 01c57672-0a0c-7ba1-0004-7d833c11c3fa
-- desc: add_query adapter call
insert overwrite into analytics.dbt_mdijoux_stored_proc.customer (CUSTOMERID, CUSTOMERNO, FIRSTNAME, LASTNAME, EMAIL, PHONE, COUNTRYCODE, STATUS) values
            (1,'C1000','Noah','Williams','noah.williams80@example.com','+1-555-6143','IE','ACTIVE'),(2,'C1001','Lucas','Nowak','lucas.nowak52@example.com','+1-555-5844','IE','ACTIVE'),(3,'C1002','Emma','Garcia','emma.garcia73@example.com','+1-555-5930','GB','ACTIVE'),(4,'C1003','Marie','Schmidt','marie.schmidt57@example.com','+1-555-8244','FR','ACTIVE'),(5,'C1004','Ben','Garcia','ben.garcia37@example.com','+1-555-9445','US','ACTIVE'),(6,'C1005','Lucas','Kelly','lucas.kelly26@example.com','+1-555-3414','GB','ACTIVE'),(7,'C1006','Pierre','Williams','pierre.williams54@example.com','+1-555-4185','FR','ACTIVE'),(8,'C1007','Linda','Jones','linda.jones97@example.com','+1-555-2746','US','ACTIVE'),(9,'C1008','Olivia','Johnson','olivia.johnson32@example.com','+1-555-2988','CA','ACTIVE'),(10,'C1009','Hans','Schmidt','hans.schmidt79@example.com','+1-555-9270','FR','ACTIVE'),(11,'C1010','Ben','Walsh','ben.walsh34@example.com','+1-555-5050','FR','ACTIVE'),(12,'C1011','Sean','Walsh','sean.walsh36@example.com','+1-555-8206','GB','ACTIVE'),(13,'C1012','Hans','Williams','hans.williams20@example.com','+1-555-4788','US','ACTIVE'),(14,'C1013','John','Nowak','john.nowak43@example.com','+1-555-9890','DE','ACTIVE'),(15,'C1014','Marie','Smith','marie.smith49@example.com','+1-555-8814','GB','ACTIVE'),(16,'C1015','Noah','Davis','noah.davis29@example.com','+1-555-5471','FR','ACTIVE'),(17,'C1016','Emma','Garcia','emma.garcia17@example.com','+1-555-9751','FR','ACTIVE'),(18,'C1017','James','Williams','james.williams18@example.com','+1-555-8564','DE','ACTIVE'),(19,'C1018','Sarah','Schmidt','sarah.schmidt36@example.com','+1-555-7906','DE','ACTIVE'),(20,'C1019','Liam','Davis','liam.davis84@example.com','+1-555-1659','US','ACTIVE'),(21,'C1020','Robert','Davis','robert.davis61@example.com','+1-555-2874','US','ACTIVE'),(22,'C1021','Liam','Garcia','liam.garcia78@example.com','+1-555-2876','GB','ACTIVE'),(23,'C1022','Marie','Rossi','marie.rossi92@example.com','+1-555-4249','DE','ACTIVE'),(24,'C1023','Lucas','Brown','lucas.brown6@example.com','+1-555-6688','GB','ACTIVE'),(25,'C1024','Sarah','Smith','sarah.smith63@example.com','+1-555-2729','DE','ACTIVE'),(26,'C1025','Olivia','Jones','olivia.jones23@example.com','+1-555-9548','DE','ACTIVE'),(27,'C1026','Hans','Walsh','hans.walsh56@example.com','+1-555-5397','FR','ACTIVE'),(28,'C1027','Olivia','Rossi','olivia.rossi4@example.com','+1-555-9098','IE','ACTIVE'),(29,'C1028','Liam','Murphy','liam.murphy36@example.com','+1-555-5526','IE','ACTIVE'),(30,'C1029','John','Davis','john.davis63@example.com','+1-555-4937','DE','ACTIVE'),(31,'C1030','Olivia','Smith','olivia.smith38@example.com','+1-555-4630','US','ACTIVE'),(32,'C1031','Aoife','Dubois','aoife.dubois96@example.com','+1-555-6419','DE','ACTIVE'),(33,'C1032','Patricia','Miller','patricia.miller16@example.com','+1-555-9779','IE','ACTIVE'),(34,'C1033','David','Kelly','david.kelly25@example.com','+1-555-5853','US','ACTIVE'),(35,'C1034','Robert','Murphy','robert.murphy7@example.com','+1-555-5786','US','ACTIVE'),(36,'C1035','Aoife','Brown','aoife.brown74@example.com','+1-555-5658','US','ACTIVE'),(37,'C1036','David','Walsh','david.walsh9@example.com','+1-555-7565','US','ACTIVE'),(38,'C1037','Mary','Jones','mary.jones73@example.com','+1-555-5978','US','ACTIVE'),(39,'C1038','Noah','Davis','noah.davis49@example.com','+1-555-8381','CA','ACTIVE'),(40,'C1039','Noah','Kelly','noah.kelly80@example.com','+1-555-1986','GB','ACTIVE'),(41,'C9001','Noah','Williams','noah.williams80@example.com','+1-555-0000','IE','ACTIVE'),(42,'C9002','Bob','Garcia','bob.different@example.com','+1-555-9445','US','ACTIVE'),(43,'C9100','Blocked','User','blocked@example.com','+1-555-1111','US','BLOCKED');
-- created_at: 2026-07-03T14:10:52.697196228+00:00
-- finished_at: 2026-07-03T14:10:53.329850282+00:00
-- elapsed: 632ms
-- outcome: success
-- dialect: snowflake
-- node_id: seed.my_new_project.customer
-- query_id: 01c57672-0a0c-7c3c-0004-7d833c11d3e6
-- desc: add_query adapter call
COMMIT;
-- created_at: 2026-07-03T14:10:53.351884322+00:00
-- finished_at: 2026-07-03T14:10:53.990043868+00:00
-- elapsed: 638ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.my_new_project.stg_customer
-- query_id: 01c57672-0a0c-7e9a-0004-7d833c11b7e2
-- desc: execute adapter call
create or replace   view analytics.dbt_mdijoux_stored_proc.stg_customer
  
  
  
  
  as (
    with source_customer as (
    select *
    from analytics.dbt_mdijoux_stored_proc.customer
),

renamed as (
    select
        customerid as customer_id,
        email,
        lastname as last_name,
        phone,
        status
    from source_customer
),

normalized as (
    select
        customer_id,
        email,
        last_name,
        phone,
        status,
        lower(trim(email)) as email_key,
        lower(trim(last_name)) || '|' || coalesce(phone, '') as last_name_phone_key
    from renamed
)

select *
from normalized

  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.my_new_project.stg_customer", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:53.995670058+00:00
-- finished_at: 2026-07-03T14:10:54.399533984+00:00
-- elapsed: 403ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.my_new_project.not_null_stg_customer_customer_id.4721d3b88d
-- query_id: 01c57672-0a0c-7c3c-0004-7d833c11d3f2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_id
from analytics.dbt_mdijoux_stored_proc.stg_customer
where customer_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.my_new_project.not_null_stg_customer_customer_id.4721d3b88d", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:54.610768799+00:00
-- finished_at: 2026-07-03T14:10:55.056182310+00:00
-- elapsed: 445ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.my_new_project.unique_stg_customer_customer_id.310773d0ea
-- query_id: 01c57672-0a0c-7e9a-0004-7d833c11b7e6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    customer_id as unique_field,
    count(*) as n_records

from analytics.dbt_mdijoux_stored_proc.stg_customer
where customer_id is not null
group by customer_id
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.my_new_project.unique_stg_customer_customer_id.310773d0ea", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:55.060040762+00:00
-- finished_at: 2026-07-03T14:10:55.699273418+00:00
-- elapsed: 639ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.my_new_project.int_customer_dupe_candidates
-- query_id: 01c57672-0a0c-7d4b-0004-7d833c11f0d6
-- desc: execute adapter call
create or replace   view analytics.dbt_mdijoux_stored_proc.int_customer_dupe_candidates
  
  
  
  
  as (
    with active_customers as (
    select *
    from analytics.dbt_mdijoux_stored_proc.stg_customer
    where status = 'ACTIVE'
),

email_groups as (
    select
        email_key,
        min(customer_id) as target_customer_id
    from active_customers
    where email_key is not null
      and email_key <> ''
    group by 1
    having count(*) > 1
),

email_candidates as (
    select distinct
        c.customer_id as source_customer_id,
        g.target_customer_id,
        'email' as match_type
    from active_customers c
    inner join email_groups g
        on c.email_key = g.email_key
    where c.customer_id <> g.target_customer_id
),

last_name_phone_groups as (
    select
        last_name_phone_key,
        min(customer_id) as target_customer_id
    from active_customers
    where last_name_phone_key is not null
      and last_name_phone_key <> '|'
    group by 1
    having count(*) > 1
),

last_name_phone_candidates as (
    select distinct
        c.customer_id as source_customer_id,
        g.target_customer_id,
        'last_name_phone' as match_type
    from active_customers c
    inner join last_name_phone_groups g
        on c.last_name_phone_key = g.last_name_phone_key
    where c.customer_id <> g.target_customer_id
),

unioned as (
    select * from email_candidates
    union all
    select * from last_name_phone_candidates
),

deduped as (
    select distinct
        source_customer_id,
        target_customer_id,
        match_type
    from unioned
)

select *
from deduped
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.my_new_project.int_customer_dupe_candidates", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:55.704161503+00:00
-- finished_at: 2026-07-03T14:10:56.226652833+00:00
-- elapsed: 522ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.my_new_project.not_null_int_customer_dupe_candidates_target_customer_id.45f4372c64
-- query_id: 01c57672-0a0c-7ba1-0004-7d833c11c3fe
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select target_customer_id
from analytics.dbt_mdijoux_stored_proc.int_customer_dupe_candidates
where target_customer_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.my_new_project.not_null_int_customer_dupe_candidates_target_customer_id.45f4372c64", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:55.705135885+00:00
-- finished_at: 2026-07-03T14:10:56.553584179+00:00
-- elapsed: 848ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.my_new_project.not_null_int_customer_dupe_candidates_source_customer_id.392bfcdb1c
-- query_id: 01c57672-0a0c-7c3c-0004-7d833c11d3f6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select source_customer_id
from analytics.dbt_mdijoux_stored_proc.int_customer_dupe_candidates
where source_customer_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.my_new_project.not_null_int_customer_dupe_candidates_source_customer_id.392bfcdb1c", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:56.557348061+00:00
-- finished_at: 2026-07-03T14:10:57.123008555+00:00
-- elapsed: 565ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.my_new_project.mart_customer_dedupe_recommendations
-- query_id: 01c57672-0a0c-7ba1-0004-7d833c11c402
-- desc: execute adapter call
create or replace   view analytics.dbt_mdijoux_stored_proc.mart_customer_dedupe_recommendations
  
  
  
  
  as (
    with candidates as (
    select *
    from analytics.dbt_mdijoux_stored_proc.int_customer_dupe_candidates
),

customers as (
    select *
    from analytics.dbt_mdijoux_stored_proc.stg_customer
),

joined as (
    select
        c.source_customer_id,
        c.target_customer_id,
        c.match_type,
        src.email as source_email,
        src.last_name as source_last_name,
        src.phone as source_phone,
        src.status as source_status,
        tgt.email as target_email,
        tgt.last_name as target_last_name,
        tgt.phone as target_phone,
        tgt.status as target_status
    from candidates c
    inner join customers src
        on c.source_customer_id = src.customer_id
    inner join customers tgt
        on c.target_customer_id = tgt.customer_id
)

select *
from joined
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.my_new_project.mart_customer_dedupe_recommendations", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:57.128294084+00:00
-- finished_at: 2026-07-03T14:10:57.842324208+00:00
-- elapsed: 714ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.my_new_project.not_null_mart_customer_dedupe_recommendations_source_customer_id.ab49e764b0
-- query_id: 01c57672-0a0c-7f5f-0004-7d833c119a52
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select source_customer_id
from analytics.dbt_mdijoux_stored_proc.mart_customer_dedupe_recommendations
where source_customer_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.my_new_project.not_null_mart_customer_dedupe_recommendations_source_customer_id.ab49e764b0", "profile_name": "user", "target_name": "default"} */;
-- created_at: 2026-07-03T14:10:57.128821142+00:00
-- finished_at: 2026-07-03T14:10:58.200093113+00:00
-- elapsed: 1.1s
-- outcome: success
-- dialect: snowflake
-- node_id: test.my_new_project.not_null_mart_customer_dedupe_recommendations_target_customer_id.f80f76b6b6
-- query_id: 01c57672-0a0c-7c3c-0004-7d833c11d3fa
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select target_customer_id
from analytics.dbt_mdijoux_stored_proc.mart_customer_dedupe_recommendations
where target_customer_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.my_new_project.not_null_mart_customer_dedupe_recommendations_target_customer_id.f80f76b6b6", "profile_name": "user", "target_name": "default"} */;
