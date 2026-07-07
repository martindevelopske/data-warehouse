-- source: stg_hte_gin_rescue_services  pk: rn_
SELECT
  rn_,
  rs_code,
  rs_organization_code,
  rs_spr_code,
  rs_version,
  rs_appl_lvl,
  rs_desc,
  rs_gl_acc_no,
  rs_remarks,
  rs_sht_desc,
  rs_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_rescue_services') }}
ORDER BY rn_, valid_from
