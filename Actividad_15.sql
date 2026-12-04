Select
    transaction_id, account_id, tx_timestamp, amount,
    AVG(amount) OVER(
    PARTITION BY account_id) AS account_avg_amout,
    SUM(amount) OVER (Partition BY account_id
    Order By tx_tiemestamp, transaction_id
    ROWS BETWEN UNBOUNDED PRECEDING AND
    CURRENT ROW) AS cumulative_gross_volume
    FROM transactions
    ORDER By account_id, tx_timestamp, transaction_id;

SELECT account_id, COUNT(*) AS
event_Count, SUM(amount) AS account_amount_
total FROM transactions Group BY account_id
ORDER By account_id;
