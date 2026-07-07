-- source: stg_gin_rescue_services  pk: rs_code
SELECT
  rs_code,
  rs_sht_desc,
  rs_spr_code,
  rs_appl_lvl,
  rs_desc,
  rs_remarks,
  rs_gl_acc_no,
  rs_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rescue_services') }}
ORDER BY rs_code, valid_from
