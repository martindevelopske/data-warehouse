-- source: stg_temp_comm_rsks  pk: tcr_code
SELECT
  tcr_code,
  tcr_reg,
  tcr_make,
  tcr_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tcr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_comm_rsks') }}
ORDER BY tcr_code, valid_from
