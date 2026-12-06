with aggregate_payments as (
  select 
    order_id,
    sum(payment_value) as total_revenue
  from {{ref('stg_payments')}}
  group by order_id
  ),
count_order_item as(
  select
    order_id,
    count(order_item_id) as item_count
  from {{ref('stg_order_items')}}
  group by order_id
  )

select
  o.order_id,
  o.customer_id,
  o.order_status,
  ag.total_revenue,
  co.item_count
from {{ref('stg_orders')}} o
left join aggregate_payments ag using (order_id)
left join count_order_item co using (order_id)



    