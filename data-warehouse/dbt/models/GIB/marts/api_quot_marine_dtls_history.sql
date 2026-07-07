-- source: stg_api_quot_marine_dtls  pk: qmd_code
SELECT
  qmd_code,
  qmd_conveyance,
  qmd_voyages,
  qmd_subject_matter,
  qmd_valuation_basis,
  qmd_rates,
  qmd_limit_one_vessel,
  qmd_limit_one_locations,
  qmd_mar_cover_note_no,
  qmd_packing_mode,
  qmd_qr_code,
  qmd_qsr_code,
  qmd_excess_perc,
  qmd_excess_min,
  qmd_min_prem,
  qmd_mark_numbers,
  qmd_basic_rate,
  qmd_war_rate,
  qmd_proforma_invoice_date,
  qmd_proforma_invoice_value,
  qmd_proforma_invoice_number,
  qmd_bulk_cargo,
  qmd_loadingat_other_text,
  qmd_discharge_port,
  qmd_port_discharge_text,
  qmd_loadingat,
  qmd_voyage_to,
  qmd_voyage_from,
  qmd_open_cover_note_no,
  qmd_trade_type,
  qmd_transhippingat,
  qmd_final_destination,
  qmd_idf_number,
  qmd_transhipping_other_text,
  qmd_ucr_number,
  qmd_postal_code,
  qmd_risk_postal_address,
  qmd_interested_party,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qmd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_quot_marine_dtls') }}
ORDER BY qmd_code, valid_from
