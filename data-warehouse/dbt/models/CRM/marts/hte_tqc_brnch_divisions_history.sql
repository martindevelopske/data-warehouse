-- source: stg_hte_tqc_brnch_divisions  pk: rn_
SELECT
  rn_,
  bdiv_brn_code,
  bdiv_code,
  bdiv_div_code,
  bdiv_wef,
  bdiv_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_brnch_divisions') }}
ORDER BY rn_, valid_from
