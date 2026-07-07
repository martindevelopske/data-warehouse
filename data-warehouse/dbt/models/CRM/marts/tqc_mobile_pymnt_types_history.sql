-- source: stg_tqc_mobile_pymnt_types  pk: mpt_code
SELECT
  mpt_code,
  mpt_sht_desc,
  mpt_desc,
  mpt_min_amt_allowed,
  mpt_max_amt_allowed,
  mpt_cou_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_mobile_pymnt_types') }}
ORDER BY mpt_code, valid_from
