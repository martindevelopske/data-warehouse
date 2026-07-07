-- source: stg_gin_marine_cert_sch  pk: gmsc_code
SELECT
  gmsc_code,
  gmsc_ipu_code,
  gmsc_at_from,
  gmsc_to,
  gmsc_vessel,
  gmsc_port_of_loading,
  gmsc_port_of_discharge,
  gmsc_transhipping,
  gmsc_goods_desc,
  gmsc_marks_numbers,
  gmsc_awb_bl_n0,
  gmsc_etd_eta,
  gmsc_basis_of_valuation,
  gmsc_clearing_agent,
  gmsc_mar_cover_note_no,
  gmsc_qr_code,
  gmsc_qsr_code,
  gmsc_conditions,
  gmsc_exclusion,
  gmsc_amt_words,
  gmsc_issued_at,
  gmsc_ucr_code,
  gmsc_pin,
  gmsc_importer,
  gmsc_cert_no,
  gmsc_importer_tel,
  gmsc_importer_email,
  gmsc_other_parties,
  gmsc_date_arrival,
  gmsc_date_departure,
  gmsc_cargo_type,
  gmsc_final_warehouse,
  gmsc_fc_amt,
  certno,
  gmsc_clnt_ref_no,
  gmsc_trade_type,
  gmsc_display_premium,
  gmsc_port_of_loading_other_text,
  gmsc_port_of_discharge_text,
  gmsc_transhipping_other_text,
  gmsc_idf_number,
  gmsc_ucr_no,
  gmsc_county,
  gmsc_conveyance,
  gmsc_built_year,
  gmsc_vessel_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gmsc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_marine_cert_sch') }}
ORDER BY gmsc_code, valid_from
