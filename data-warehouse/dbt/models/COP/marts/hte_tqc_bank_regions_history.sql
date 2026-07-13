-- source: stg_hte_tqc_bank_regions  pk: rn_
SELECT
  rn_,
  bnkr_agn_code,
  bnkr_code,
  bnkr_org_code,
  bnkr_reg_code,
  bnkr_wef,
  bnkr_wet,
  bnkr_name,
  bnkr_sht_desc,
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
FROM {{ ref('stg_hte_tqc_bank_regions') }}
ORDER BY rn_, valid_from
