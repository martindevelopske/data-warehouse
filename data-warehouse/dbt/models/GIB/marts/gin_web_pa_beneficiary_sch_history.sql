-- source: stg_gin_web_pa_beneficiary_sch  pk: paben_code
SELECT
  paben_code,
  paben_ipu_code,
  paben_beneficiary,
  paben_addr,
  paben_dob,
  paben_ben_relation,
  paben_id_no,
  paben_email,
  paben_passport_no,
  paben_telephone_no,
  paben_proportion,
  paben_type,
  paben_qr_code,
  paben_pains_code,
  paben_guardian_name,
  paben_guardian_tel,
  paben_clnt_code,
  paben_item_no,
  paben_qp_code,
  paben_quot_code,
  paben_relationship,
  paben_sch_reg_no,
  paben_stud_ben,
  paben_stud_class,
  paben_pin_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY paben_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_pa_beneficiary_sch') }}
ORDER BY paben_code, valid_from
