-- source: stg_tqc_bank_regions  pk: bnkr_code
SELECT
  bnkr_code,
  bnkr_org_code,
  bnkr_sht_desc,
  bnkr_name,
  bnkr_wef,
  bnkr_wet,
  bnkr_reg_code,
  bnkr_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bnkr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_bank_regions') }}
ORDER BY bnkr_code, valid_from
