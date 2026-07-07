-- source: stg_hte_tqc_msg_templates  pk: rn_
SELECT
  rn_,
  msgt_code,
  msgt_prod_code,
  msgt_sys_code,
  msgt_tss_code,
  msg_theme_color,
  msgt_active,
  msgt_appl_level,
  msgt_default,
  msgt_email_address,
  msgt_embedded_image_url,
  msgt_html_msg,
  msgt_is_html,
  msgt_msg,
  msgt_msg_subject,
  msgt_recipient,
  msgt_recipient_name,
  msgt_sender,
  msgt_sht_desc,
  msgt_sys_module,
  msgt_sys_prod,
  msgt_sys_prod_name,
  msgt_temp_purpose,
  msgt_type,
  msgt_image_body,
  msgt_msg_html,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_msg_templates') }}
ORDER BY rn_, valid_from
