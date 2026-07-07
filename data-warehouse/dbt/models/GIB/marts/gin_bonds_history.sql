-- source: stg_gin_bonds  pk: bon_code
SELECT
  bon_code,
  bon_ipu_code,
  bon_bond_no,
  bon_immigrant_name,
  bon_obligor,
  obligor_addrs,
  bon_immigrant_addrs,
  bon_immigrant_town,
  bon_immigrant_country,
  bon_obligor_town,
  bon_obligor_country,
  bon_immig_type,
  bon_obl_type,
  bon_bond_amount,
  bon_type,
  bon_employer,
  bon_qr_code,
  bon_qsr_code,
  bon_contract_date,
  bon_signs,
  bon_title,
  bon_contract_details,
  bon_sub_contractor,
  bon_immig_bank,
  bon_immig_bank_branch,
  bon_immig_bank_account,
  bon_bnk_code,
  bon_bbr_code,
  bon_employer_addrs,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bon_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bonds') }}
ORDER BY bon_code, valid_from
