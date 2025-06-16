with customers as (
    select * from {{ source('raw_data', 'customer') }}
),

orders as (
    select * from {{ source('raw_data', 'order_detail') }}
)

select
    c.customer_id,
    c.first_name,
    c.last_name,
    c.country,
    o.order_id,
    o.order_amount,
    o.order_date
from customers c
left join orders o on c.customer_id = o.customer_id
