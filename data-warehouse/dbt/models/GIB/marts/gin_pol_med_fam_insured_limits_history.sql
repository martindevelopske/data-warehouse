-- source: stg_gin_pol_med_fam_insured_limits  pk: pmfil_code
SELECT
  pmfil_code,
  pmfil_pmcfd_code,
  pmfil_pol_batch_no,
  pmfil_ipu_code,
  pmfil_pil_code,
  pmfil_fam_size,
  pmfil_limit,
  pmfil_limit_type,
  pmfil_prem_amt,
  pmfil_si,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pmfil_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_med_fam_insured_limits') }}
ORDER BY pmfil_code, valid_from
