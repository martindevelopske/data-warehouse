-- source: stg_gin_exceptions_prn  pk: exc_code
SELECT
  exc_code,
  exc_head,
  exc_wording,
  exc_det_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY exc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_exceptions_prn') }}
ORDER BY exc_code, valid_from
