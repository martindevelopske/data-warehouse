-- source: stg_dmvic_loaded_data  pk: no
SELECT
  no,
  transaction_date,
  certificate,
  company_name,
  intermediary,
  cancelled_by,
  cancellation_date,
  cancellation_reason,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_dmvic_loaded_data') }}
ORDER BY no, valid_from
