-- source: stg_gin_event_accumulation  pk: evacc_code
SELECT
  evacc_code,
  evacc_cmb_claim_no,
  evacc_eve_code,
  evacc_date,
  evacc_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY evacc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_event_accumulation') }}
ORDER BY evacc_code, valid_from
