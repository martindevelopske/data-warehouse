-- source: stg_tqc_bank_accounts  pk: bact_code
SELECT
  bact_code,
  bact_name,
  bact_account_no,
  bact_bbr_code,
  bact_cell_nos,
  bact_tel_nos,
  bact_account_type,
  bact_default,
  bact_cur_code,
  bact_acc_code,
  bact_account_officer,
  bact_iban,
  bact_status,
  bact_bvn_no,
  bact_wef_date,
  bact_wet_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bact_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_bank_accounts') }}
ORDER BY bact_code, valid_from
