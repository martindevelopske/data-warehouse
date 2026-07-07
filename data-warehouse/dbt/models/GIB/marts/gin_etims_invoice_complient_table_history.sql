-- source: stg_gin_etims_invoice_complient_table  pk: ect_code
SELECT
  ect_code,
  ect_qr_code,
  ect_qr_url_link,
  ect_consent_accepted,
  ect_consent_update_date,
  ect_approved,
  ect_approved_date,
  ect_copdt_code,
  ect_agn_code,
  ect_url_sent_link_date,
  ect_decline_reason,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ect_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_etims_invoice_complient_table') }}
ORDER BY ect_code, valid_from
