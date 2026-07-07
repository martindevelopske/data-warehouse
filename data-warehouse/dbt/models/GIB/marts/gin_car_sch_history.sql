-- source: stg_gin_car_sch  pk: gcs_code
SELECT
  gcs_code,
  gcs_ipu_code,
  gcs_item,
  gcs_sum_insured,
  gcs_deductible,
  gcs_contract_title,
  gcs_construction_site,
  gcs_item_no,
  gcs_deductible_yn,
  gcs_item_details,
  gcs_qr_code,
  gcs_qsr_code,
  gcs_principal_name,
  gcs_principal_addrs,
  gcs_contrct_price,
  gcs_materials,
  gcs_plants_machinery,
  gcs_debril,
  gcs_prof_fees,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_car_sch') }}
ORDER BY gcs_code, valid_from
