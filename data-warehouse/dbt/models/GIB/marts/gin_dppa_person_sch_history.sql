-- source: stg_gin_dppa_person_sch  pk: dppa_code
SELECT
  dppa_code,
  dppa_ipu_code,
  dppa_item_no,
  dppa_person,
  dppa_dob,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dppa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dppa_person_sch') }}
ORDER BY dppa_code, valid_from
