-- source: stg_gin_quotation_revisions  pk: quotr_code
SELECT
  quotr_code,
  quotr_quot_code,
  quotr_quot_no,
  quotr_revised_quot_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY quotr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_revisions') }}
ORDER BY quotr_code, valid_from
