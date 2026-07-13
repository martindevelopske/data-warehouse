-- source: stg_tqc_client_accounts  pk: clna_code
SELECT
  clna_code,
  clna_name,
  clna_clnt_code,
  clna_created_by,
  clna_date_created,
  clna_status,
  clna_remarks,
  clna_wef,
  clna_wet,
  clna_div_code,
  clna_cnt_title,
  clna_cnt_smsno,
  clna_cnt_name,
  clna_cnt_email,
  clna_sht_desc,
  clna_modified_by,
  clna_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clna_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_accounts') }}
ORDER BY clna_code, valid_from
