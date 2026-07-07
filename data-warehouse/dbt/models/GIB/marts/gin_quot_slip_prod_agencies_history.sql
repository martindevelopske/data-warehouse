-- source: stg_gin_quot_slip_prod_agencies  pk: qspa_code
SELECT
  qspa_code,
  qspa_quos_code,
  qspa_agn_code,
  qspa_agn_sht_desc,
  qspa_qsp_code,
  qspa_selected,
  qspa_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qspa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_slip_prod_agencies') }}
ORDER BY qspa_code, valid_from
