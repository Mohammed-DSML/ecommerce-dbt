select
      order_id,
      payment_value,
      payment_type
from {{ref('order_payments')}}