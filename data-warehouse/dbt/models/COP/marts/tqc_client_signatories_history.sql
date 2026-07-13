-- source: stg_tqc_client_signatories  pk: clnsig_code
SELECT
  clnsig_code,
  clnsig_address,
  clnsig_clnt_code,
  clnsig_date_of_birth,
  clnsig_email,
  clnsig_gender,
  clnsig_means_of_id,
  clnsig_means_of_id_val,
  clnsig_name,
  clnsig_nationality,
  clnsig_occupation,
  clnsig_phone_no,
  clnsig_place_of_birth,
  clnsig_pob_country,
  clnsig_pob_state,
  clnsig_pob_town,
  clnsig_source_of_income,
  clnsig_tax_no,
  clnsig_title,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnsig_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_signatories') }}
ORDER BY clnsig_code, valid_from
