-- source: stg_tex_ren_policy_insured_limits  pk: pil_code
SELECT
  pil_code,
  pil_desc,
  pil_limit_amt,
  pil_prem_amt,
  pil_sect_sht_desc,
  pil_sect_type,
  pil_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pil_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_ren_policy_insured_limits') }}
ORDER BY pil_code, valid_from
