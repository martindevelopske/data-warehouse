-- source: stg_gin_quotation_slip_risks  pk: qsr_code
SELECT
  qsr_code,
  qsr_qsp_code,
  qsr_scl_code,
  qsr_covt_code,
  qsr_quos_code,
  qsr_property_id,
  qsr_item_desc,
  qsr_wef,
  qsr_wet,
  qsr_value,
  qsr_cvt_desc,
  qsr_location,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_slip_risks') }}
ORDER BY qsr_code, valid_from
