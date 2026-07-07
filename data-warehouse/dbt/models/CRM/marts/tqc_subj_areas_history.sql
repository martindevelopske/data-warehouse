-- source: stg_tqc_subj_areas  pk: subj_area_code
SELECT
  subj_area_code,
  subj_area_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY subj_area_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_subj_areas') }}
ORDER BY subj_area_code, valid_from
