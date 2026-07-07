-- source: stg_tqc_client_directors  pk: clntdir_code
SELECT
  clntdir_code,
  clntdir_clnt_code,
  clntdir_year,
  clntdir_name,
  clntdir_qualifications,
  clntdir_pct_holdg,
  clntdir_designation,
  clntdir_address,
  clntdir_date_of_birth,
  clntdir_email,
  clntdir_gender,
  clntdir_means_of_id,
  clntdir_means_of_id_val,
  clntdir_nationality,
  clntdir_occupation,
  clntdir_phone_no,
  clntdir_place_of_birth,
  clntdir_pobcountry,
  clntdir_pobstate,
  clntdir_pobtown,
  clntdir_source_of_income,
  clntdir_tax_no,
  clntdir_title,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clntdir_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_directors') }}
ORDER BY clntdir_code, valid_from
