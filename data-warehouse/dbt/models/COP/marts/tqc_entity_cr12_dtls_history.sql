-- source: stg_tqc_entity_cr12_dtls  pk: cr12_entity_code
SELECT
  cr12_entity_code,
  cr12_entity_cert_ref_no,
  cr12_entity_cert_reg_yr,
  cr12_entity_cert_name,
  cr12_entity_address,
  cr12_entity_category,
  cr12_entity_wlth_code,
  cr12_entity_created_by,
  cr12_entity_created_date,
  cr12_entity_modified_by,
  cr12_entity_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cr12_entity_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_entity_cr12_dtls') }}
ORDER BY cr12_entity_code, valid_from
