-- source: stg_gin_quot_products  pk: qp_code
SELECT
  qp_code,
  qp_pro_code,
  qp_pro_sht_desc,
  qp_wef_date,
  qp_wet_date,
  qp_quot_code,
  qp_quot_no,
  qp_quot_revision_no,
  qp_total_si,
  qp_premium,
  qp_comm,
  qp_remarks,
  qp_fap,
  qp_status,
  qp_binder,
  qp_bind_code,
  qp_sub_comm_amt,
  qp_agn_code,
  qp_agnt_sht_desc,
  qp_mktr_com_amt,
  qp_converted,
  qp_lta_comm_amt,
  qp_quick_quote,
  qp_quot_time,
  qp_complete,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_products') }}
ORDER BY qp_code, valid_from
