-- source: stg_tqc_inc_departments  pk: idep_code
SELECT
  idep_code,
  idep_sht_desc,
  idep_desc,
  idep_sys_code,
  idep_brn_code,
  idep_brn_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY idep_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_inc_departments') }}
ORDER BY idep_code, valid_from
