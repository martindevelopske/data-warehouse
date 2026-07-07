-- source: stg_gin_insured_props  pk: inp_code
SELECT
  inp_code,
  inp_pa,
  inp_alp_proposal_no,
  inp_prp_code,
  inp_category,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY inp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_insured_props') }}
ORDER BY inp_code, valid_from
