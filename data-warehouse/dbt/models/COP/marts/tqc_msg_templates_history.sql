-- source: stg_tqc_msg_templates  pk: msgt_code
SELECT
  msgt_code,
  msgt_sht_desc,
  msgt_msg,
  msgt_sys_code,
  msgt_sys_module,
  msgt_type,
  msgt_default,
  msgt_prod_code,
  msgt_created_by,
  msgt_updated_by,
  msgt_msg_subject,
  msgt_sys_prod_name,
  msgt_sys_prod,
  msgt_html_msg,
  msgt_is_html,
  msg_recipient,
  msg_theme_color,
  msgt_sender,
  msgt_not_code,
  msgt_active,
  msgt_created_date,
  msgt_modified_date,
  msgt_embedded_image_url,
  msgt_image_body,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY msgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_msg_templates') }}
ORDER BY msgt_code, valid_from
