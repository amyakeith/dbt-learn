select
    id,
    orderid, 
    paymentmethod,
    payment_status,
    amount,
    created
from {{ source('stripe', 'payment') }}