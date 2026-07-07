-- source: stg_gin_pol_misc_coin_fees  pk: pmcf_code
SELECT
  pmcf_code,
  pmcf_pofe_code,
  pmcf_agnt_agent_code,
  pmcf_agnt_sht_desc,
  pmcf_perct,
  pmcf_amount,
  pmcf_payable,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pmcf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_misc_coin_fees') }}
ORDER BY pmcf_code, valid_from
