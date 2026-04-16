{{ config(materialized='table') }}

with orders as (
    select * from {{ ref('stg_orders') }}
),

order_values as (
    select * from {{ ref('int_order_values_aggregated') }}
),

final as (
    select
        o.order_id,
        o.user_id,
        o.status,
        o.gender,
        o.num_of_item,
        o.created_at,
        o.shipped_at,
        o.delivered_at,
        o.returned_at,
        ov.total_sale_price,
        ov.total_cost,
        ov.total_margin,
        ov.item_count
    from orders o
    left join order_values ov using (order_id)
)

select * from final
