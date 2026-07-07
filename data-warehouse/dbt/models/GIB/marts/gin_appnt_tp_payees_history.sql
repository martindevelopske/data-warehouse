-- source: stg_gin_appnt_tp_payees  pk: aptpp_code
SELECT
  aptpp_code,
  aptpp_cbp_code,
  aptpp_cmb_claim_no,
  aptpp_appnt_dt,
  aptpp_reason,
  aptpp_created_by,
  aptpp_authorised,
  aptpp_authorised_by,
  aptpp_authorised_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aptpp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_appnt_tp_payees') }}
ORDER BY aptpp_code, valid_from
