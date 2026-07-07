-- source: stg_gin_firets_workmens_position  pk: fwctsp_code
SELECT
  fwctsp_code,
  fwctsp_ipu_code,
  fwctsp_position,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fwctsp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_firets_workmens_position') }}
ORDER BY fwctsp_code, valid_from
