with customer_orders as (
    select * from {{ ref('customer_orders') }}
)

select
    customer_id,
    first_name,
    last_name,
    country,
    sum(order_amount) as total_order_amount
from customer_orders
group by 1, 2, 3, 4
