-- source: stg_gin_master_trans_error_log  pk: mtranerr_code
SELECT
  mtranerr_code,
  mtranerr_cr_no,
  mtranerr_dr_no,
  mtranerr_date,
  mtranerr_errmsg,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtranerr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_master_trans_error_log') }}
ORDER BY mtranerr_code, valid_from
