-- source: stg_tqc_postal_codes  pk: pst_code
SELECT
  pst_code,
  pst_twn_code,
  pst_desc,
  pst_zip_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pst_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_postal_codes') }}
ORDER BY pst_code, valid_from
