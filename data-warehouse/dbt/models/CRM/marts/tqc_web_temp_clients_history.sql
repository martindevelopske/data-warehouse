-- source: stg_tqc_web_temp_clients  pk: wtmp_clnt_code
SELECT
  wtmp_clnt_code,
  wtmp_clnt_title,
  wtmp_clnt_type,
  wtmp_clnt_fname,
  wtmp_clnt_mname,
  wtmp_clnt_lname,
  wtmp_clnt_dob,
  wtmp_clnt_verif_type,
  wtmp_clnt_verif_code,
  wtmp_clnt_verif_expires_at,
  wtmp_clnt_gender,
  wtmp_clnt_email,
  wtmp_clnt_mobile_no,
  wtmp_clnt_verif_token,
  wtmp_clnt_mobile_no_verified,
  wtmp_clnt_email_verified,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wtmp_clnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_temp_clients') }}
ORDER BY wtmp_clnt_code, valid_from
