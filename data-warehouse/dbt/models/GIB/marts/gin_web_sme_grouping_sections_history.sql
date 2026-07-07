-- source: stg_gin_web_sme_grouping_sections  pk: gwsgs_code
SELECT
  gwsgs_code,
  gwsgs_grp_code,
  gwsgs_sect_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gwsgs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_sme_grouping_sections') }}
ORDER BY gwsgs_code, valid_from
