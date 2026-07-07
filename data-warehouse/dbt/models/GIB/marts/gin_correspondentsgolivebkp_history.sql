-- source: stg_gin_correspondentsgolivebkp  pk: cor_code
SELECT
  cor_code,
  cor_name,
  cor_post_add,
  cor_town,
  cor_cou_code,
  cor_type,
  cor_phone,
  cor_fax,
  cor_email,
  cor_title,
  cor_zip,
  cor_physical_address,
  cor_contact,
  cor_cort_code,
  cor_pin_no,
  cor_vat_no,
  cor_bank_acc_no,
  cor_bbr_code,
  cor_mobile_phone,
  cor_bbr_swift_code,
  town,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cor_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_correspondentsgolivebkp') }}
ORDER BY cor_code, valid_from
