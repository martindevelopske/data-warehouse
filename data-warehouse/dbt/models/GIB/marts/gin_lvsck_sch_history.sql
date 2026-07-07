-- source: stg_gin_lvsck_sch  pk: lvs_code
SELECT
  lvs_code,
  lvs_ipu_code,
  lvs_item_no,
  lvs_variety,
  lvs_veg_prd,
  lvs_hectares,
  lvs_age,
  lvs_planting_dist,
  lvs_no_of_plnts,
  lvs_input_cost,
  lvs_ann_prdn,
  lvs_sales_value,
  lvs_markets_spld,
  lvs_si,
  lvs_qr_code,
  lvs_qsr_code,
  lvs_id,
  lvs_animal,
  lvs_breed,
  lvs_purpose,
  lvs_sex,
  lvs_micro_chip_no,
  lvs_vet_services_limit,
  lvs_lattitude,
  lvs_longitude,
  lvs_destination_fr,
  lvs_destination_to,
  lvs_mode,
  lvs_nature,
  lvs_last_planting,
  lvs_harvesting_ded,
  lvs_average,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lvs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_lvsck_sch') }}
ORDER BY lvs_code, valid_from
