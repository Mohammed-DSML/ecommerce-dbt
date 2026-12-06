select
    order_id,
    product_id,
    price,
    order_item_id,
    freight_value
from {{ref('order_items')}}
