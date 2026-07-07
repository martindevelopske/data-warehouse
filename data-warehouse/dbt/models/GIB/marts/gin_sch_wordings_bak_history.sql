-- source: stg_gin_sch_wordings_bak  pk: sw_code
SELECT
  sw_code,
  sw_scl_code,
  sw_subject,
  sw_wording,
  sw_template_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sw_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sch_wordings_bak') }}
ORDER BY sw_code, valid_from
