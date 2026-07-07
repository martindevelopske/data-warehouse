-- source: stg_gin_fid_gur_other_dtls  pk: fdg_code
SELECT
  fdg_code,
  fdg_fdg_code,
  fdg_part_time,
  fdg_prd_years,
  fdg_prev_address,
  fdg_security_req,
  fdg_prems_paid_by,
  fdg_other_income,
  fdg_references,
  fdg_refer_business,
  fdg_bankrupt,
  fdg_terminated,
  fdg_agency_deprived,
  fdg_surety,
  fdg_debts_liabilities,
  fdg_guarantee,
  fdg_maiden_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fdg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fid_gur_other_dtls') }}
ORDER BY fdg_code, valid_from
