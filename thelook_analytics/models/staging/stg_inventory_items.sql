with source as (
    select * from {{ source('thelook_ecommerce', 'inventory_items') }}
),

renamed as (
    select
        id                             as inventory_item_id,
        product_id,
        product_distribution_center_id as distribution_center_id,
        product_name,
        product_brand,
        product_category,
        product_department,
        product_sku                    as sku,
        product_retail_price           as retail_price,
        cost,
        created_at,
        sold_at
    from source
)

select * from renamed
