-- source: stg_tqc_client_accounts_audit  pk: clnaa_code
SELECT
  clnaa_code,
  clna_code,
  clna_sht_desc_old,
  clna_sht_desc_new,
  clna_name_old,
  clna_name_new,
  clna_status_old,
  clna_status_new,
  clna_remarks_old,
  clna_remarks_new,
  clna_wef_old,
  clna_wef_new,
  clna_wet_old,
  clna_wet_new,
  clna_div_code_old,
  clna_div_code_new,
  clnaa_operation,
  clnaa_operation_date,
  clnaa_operation_done_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnaa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_accounts_audit') }}
ORDER BY clnaa_code, valid_from
