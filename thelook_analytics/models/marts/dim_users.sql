{{ config(materialized='table') }}

with users as (
    select * from {{ ref('stg_users') }}
),

order_summary as (
    select * from {{ ref('int_user_order_summary') }}
),

final as (
    select
        u.user_id,
        u.first_name,
        u.last_name,
        u.email,
        u.age,
        u.gender,
        u.street_address,
        u.city,
        u.state,
        u.postal_code,
        u.country,
        u.latitude,
        u.longitude,
        u.traffic_source,
        u.created_at,
        os.first_order_at,
        os.last_order_at,
        os.total_orders,
        date_diff(
            date(os.last_order_at),
            date(u.created_at),
            day
        ) as customer_tenure_days
    from users u
    left join order_summary os using (user_id)
)

select * from final
