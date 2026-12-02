with orders as (

    select * from {{ ref('stg_jaffle_shop__orders') }}

),

payments as (

    select * from {{ ref('stg_stripe__payments') }}

),

order_payments as (

    select 
        orderid,
        sum(case when payment_status = 'success' then amount end) as order_payment_amount 
    from payments 
    group by orderid

),

final as (

    select 
        orders.order_id, 
        orders.customer_id, 
        coalesce(order_payment_amount, 0) as amount
    from orders 
    left join order_payments 
        on orders.order_id = order_payments.orderid

)

select * from final
