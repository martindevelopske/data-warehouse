-- source: stg_gin_salvage_buyers  pk: sb_code
SELECT
  sb_code,
  sb_id_no,
  sb_dob,
  sb_address,
  sb_mail_twn,
  sb_phone,
  sb_email,
  sb_other_names,
  sb_surname,
  sb_occupation,
  sb_zip,
  sb_gender,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_salvage_buyers') }}
ORDER BY sb_code, valid_from
