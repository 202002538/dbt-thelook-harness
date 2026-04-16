with order_items as (
    select * from {{ ref('int_order_items_joined') }}
),

aggregated as (
    select
        order_id,
        sum(sale_price)  as total_sale_price,
        sum(cost)        as total_cost,
        sum(margin)      as total_margin,
        count(order_item_id) as item_count
    from order_items
    group by order_id
)

select * from aggregated
