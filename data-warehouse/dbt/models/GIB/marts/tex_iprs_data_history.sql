-- source: stg_tex_iprs_data  pk: iprs_code
SELECT
  iprs_code,
  iprs_dob,
  iprs_fetch_type,
  iprs_firstname,
  iprs_gender,
  iprs_idno,
  iprs_othernames,
  iprs_passport,
  iprs_pinno,
  iprs_surname,
  iprs_validated_by,
  iprs_validated_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY iprs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_iprs_data') }}
ORDER BY iprs_code, valid_from
