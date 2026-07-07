-- source: stg_tqc_leads_sources  pk: ldsrc_code
SELECT
  ldsrc_code,
  ldsrc_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ldsrc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_leads_sources') }}
ORDER BY ldsrc_code, valid_from
