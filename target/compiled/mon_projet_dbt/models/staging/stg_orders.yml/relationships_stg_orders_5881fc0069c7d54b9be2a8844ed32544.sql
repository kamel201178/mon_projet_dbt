
    
    

with child as (
    select customer_name_key as from_field
    from `my_dbt_db`.`stg_orders`
    where customer_name_key is not null
),

parent as (
    select customer_name_key as to_field
    from `my_dbt_db`.`stg_customers`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


