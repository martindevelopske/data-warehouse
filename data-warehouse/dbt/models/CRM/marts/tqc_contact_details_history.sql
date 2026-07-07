-- source: stg_tqc_contact_details  pk: cntct_code
SELECT
  cntct_code,
  cntct_tpa_code,
  cntct_title,
  cntct_receive_edoc,
  cntct_email_address,
  cntct_sms_number,
  cntct_phone_number,
  cntct_fax_number,
  cntct_title_id,
  cntct_social_media_url,
  cntct_website_url,
  cntct_contact_channel,
  cntct_whatsapp_number,
  cntct_email_verified,
  cntct_phone_verified,
  cntct_modified_date,
  cntct_modified_by,
  cntct_created_date,
  cntct_created_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cntct_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_contact_details') }}
ORDER BY cntct_code, valid_from
