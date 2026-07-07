-- source: stg_tqc_client_cr12_dtls  pk: cr12_code
SELECT
  cr12_code,
  cr12_clnt_code,
  cr12_caml_code,
  cr12_cert_ref_no,
  cr12_cert_reg_yr,
  cr12_created_by,
  cr12_created_date,
  cr12_modified_by,
  cr12_modified_date,
  cr12_cert_name,
  cr12_address,
  cr12_category,
  cr12_wlth_code,
  cr12_dir_name,
  cr12_dir_idregno,
  cr12_dir_dob,
  cr12_dir_title,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cr12_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_cr12_dtls') }}
ORDER BY cr12_code, valid_from
