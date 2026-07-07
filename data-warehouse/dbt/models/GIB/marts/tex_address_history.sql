-- source: stg_tex_address  pk: add_code
SELECT
  add_code,
  add_alternate_tel_no,
  add_contact_person,
  add_contact_title,
  add_email_address,
  add_fax_no,
  add_tel_no,
  add_physical_address,
  add_postal_address,
  add_street,
  add_web_address,
  add_twn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY add_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_address') }}
ORDER BY add_code, valid_from
