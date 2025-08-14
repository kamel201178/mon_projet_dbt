select
      count(*) as failures,
      case
        when count(*) <> 0 then 'true'
        else 'false'
      end as should_warn,
      case
        when count(*) <> 0 then 'true'
        else 'false'
      end as should_error
    from (
      
    
    



select customer_name_key
from `my_dbt_db`.`stg_orders`
where customer_name_key is null



      
    ) dbt_internal_test