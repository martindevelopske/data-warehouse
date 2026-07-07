-- source: stg_gin_firets_workmens_comp  pk: fwcts_code
SELECT
  fwcts_code,
  fwcts_number_employed,
  fwcts_workmen_type,
  fwcts_amt,
  fwcts_itemno,
  fwcts_fwctsp_code,
  fwcts_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fwcts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_firets_workmens_comp') }}
ORDER BY fwcts_code, valid_from
