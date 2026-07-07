-- source: stg_gin_agn_report  pk: rm_month_code
SELECT
  rm_month_code,
  rm_month_name,
  months,
  yr,
  mtran_client_type,
  agn_name,
  agn_code,
  mtran_whtx,
  comm,
  mtran_control_acc,
  agn_postal_address,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rm_month_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agn_report') }}
ORDER BY rm_month_code, valid_from
