-- source: stg_tqc_user_rights_log  pk: url_code
SELECT
  url_code,
  url_usr_code,
  url_usr_username,
  url_sprc_process,
  url_sprca_sht_desc,
  url_sprsa_sub_area,
  url_prcs_area,
  url_prsc_sub_area,
  url_sys_code,
  url_srls_code,
  url_amount,
  url_dr_cr,
  url_usr_name,
  url_log_date,
  url_reason,
  url_sprsa_type,
  url_sprc_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY url_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_rights_log') }}
ORDER BY url_code, valid_from
