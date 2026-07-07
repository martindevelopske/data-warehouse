-- source: stg_api_web_insured_limits_rec  pk: pilw_code
SELECT
  pilw_code,
  pilw_ipuw_ipu_code,
  pilw_sect_sht_desc,
  pilw_sect_desc,
  pilw_limit_amt,
  pilw_prem_rate,
  pilw_free_limit,
  pilw_prem_amt,
  pilw_ipuw_code,
  pilw_min_prem_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pilw_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_web_insured_limits_rec') }}
ORDER BY pilw_code, valid_from
