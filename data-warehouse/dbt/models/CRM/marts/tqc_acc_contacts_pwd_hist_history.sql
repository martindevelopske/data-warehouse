-- source: stg_tqc_acc_contacts_pwd_hist  pk: accph_code
SELECT
  accph_code,
  accph_accc_code,
  accph_accc_username,
  accph_pwd,
  accph_pwd_change_dt,
  accc_pwd_change_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accph_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_acc_contacts_pwd_hist') }}
ORDER BY accph_code, valid_from
