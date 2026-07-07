-- source: stg_tqc_insurers  pk: ins_code
SELECT
  ins_code,
  ins_sht_desc,
  ins_name,
  ins_ira_license_no,
  ins_pin_no,
  ins_reg_no,
  ins_email,
  ins_phone_no,
  ins_physical_addr,
  ins_status,
  ins_created_by,
  ins_created_date,
  ins_modified_by,
  ins_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ins_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_insurers') }}
ORDER BY ins_code, valid_from
