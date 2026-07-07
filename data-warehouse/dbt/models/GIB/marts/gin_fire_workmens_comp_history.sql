-- source: stg_gin_fire_workmens_comp  pk: fwc_number_employed
SELECT
  fwc_number_employed,
  fwc_workmen_type,
  fwc_ipp_code,
  fwc_ipu_code,
  fwc_code,
  fwc_amt,
  fwc_itemno,
  fwc_position,
  fwc_qr_code,
  fwc_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fwc_number_employed ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_workmens_comp') }}
ORDER BY fwc_number_employed, valid_from
