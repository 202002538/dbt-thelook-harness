with orders as (
    select * from {{ ref('stg_orders') }}
),

summary as (
    select
        user_id,
        min(created_at) as first_order_at,
        max(created_at) as last_order_at,
        count(order_id) as total_orders
    from orders
    group by user_id
)

select * from summary
