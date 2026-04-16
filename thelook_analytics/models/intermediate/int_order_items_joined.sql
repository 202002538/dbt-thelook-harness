with order_items as (
    select * from {{ ref('stg_order_items') }}
),

products as (
    select * from {{ ref('stg_products') }}
),

joined as (
    select
        oi.order_item_id,
        oi.order_id,
        oi.user_id,
        oi.product_id,
        oi.inventory_item_id,
        oi.status,
        oi.created_at,
        oi.shipped_at,
        oi.delivered_at,
        oi.returned_at,
        p.name          as product_name,
        p.category      as product_category,
        p.brand         as product_brand,
        p.cost,
        oi.sale_price,
        oi.sale_price - p.cost as margin
    from order_items oi
    left join products p using (product_id)
)

select * from joined
