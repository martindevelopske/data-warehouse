-- source: stg_gin_pol_med_cat_family_details  pk: pmcfd_code
SELECT
  pmcfd_code,
  pmcfd_pol_batch_no,
  pmcfd_ipu_code,
  pmcfd_fam_size,
  pmcfd_units,
  pmcfd_males,
  pmcfd_females,
  pmcfd_si,
  pmcfd_prem_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pmcfd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_med_cat_family_details') }}
ORDER BY pmcfd_code, valid_from
