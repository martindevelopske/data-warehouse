-- source: stg_tqc_sys_applicable_areas  pk: saa_code
SELECT
  saa_code,
  saa_sys_code,
  saa_description,
  saa_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY saa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_applicable_areas') }}
ORDER BY saa_code, valid_from
