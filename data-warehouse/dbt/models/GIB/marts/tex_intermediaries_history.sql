-- source: stg_tex_intermediaries  pk: int_code
SELECT
  int_code,
  int_sht_desc,
  int_email_address,
  int_name,
  int_reg_code,
  int_tel_no,
  int_act_code,
  int_brn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY int_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_intermediaries') }}
ORDER BY int_code, valid_from
