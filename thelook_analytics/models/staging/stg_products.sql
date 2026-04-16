with source as (
    select * from {{ source('thelook_ecommerce', 'products') }}
),

renamed as (
    select
        id                     as product_id,
        distribution_center_id,
        name,
        brand,
        category,
        department,
        sku,
        cost,
        retail_price
    from source
)

select * from renamed
