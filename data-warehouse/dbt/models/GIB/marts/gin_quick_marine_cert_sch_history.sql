-- source: stg_gin_quick_marine_cert_sch  pk: gmsc_code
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
  gmsc_qqtn_code,
  gmsc_voyage_no,
  gmsc_clearing_agent_pin,
  gmsc_despatch_dt,
  gmsc_arrival_est_dt,
  gmsc_other_parties,
  gmsc_ucr_code,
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
FROM {{ ref('stg_gin_quick_marine_cert_sch') }}
ORDER BY gmsc_code, valid_from
