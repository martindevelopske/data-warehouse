-- source: stg_gin_hosp_bereav_sch  pk: hpbr_code
SELECT
  hpbr_code,
  hpbr_ipu_code,
  hpbr_person,
  hpbr_age,
  hpbr_relationship,
  hpbr_hopcash,
  hpbr_hopbereav_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hpbr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_hosp_bereav_sch') }}
ORDER BY hpbr_code, valid_from
