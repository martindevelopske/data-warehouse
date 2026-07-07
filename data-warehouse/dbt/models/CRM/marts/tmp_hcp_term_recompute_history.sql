-- source: stg_tmp_hcp_term_recompute  pk: pol_code
SELECT
  pol_code,
  endr_code,
  pol_term,
  pol_extended_term,
  endr_extended_term,
  endr_term,
  new_term,
  pol_maturity_date,
  endr_cover_to_date,
  endr_maturity_date,
  new_maturity_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tmp_hcp_term_recompute') }}
ORDER BY pol_code, valid_from
