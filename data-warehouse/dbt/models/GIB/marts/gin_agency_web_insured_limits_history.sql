-- source: stg_gin_agency_web_insured_limits  pk: awl_code
SELECT
  awl_code,
  awl_ipu_code,
  awl_sect_sht_desc,
  awl_sect_desc,
  awl_limit_amt,
  awl_brk_code,
  awl_prem_rate,
  awl_free_limit,
  awl_prem_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_insured_limits') }}
ORDER BY awl_code, valid_from
