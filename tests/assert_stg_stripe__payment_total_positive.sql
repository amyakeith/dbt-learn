select order_id, 
    sum(amount_dollars) as total_amount
from {{ ref('stg_stripe__payments') }}
group by order_id
having sum(amount_dollars) < 0