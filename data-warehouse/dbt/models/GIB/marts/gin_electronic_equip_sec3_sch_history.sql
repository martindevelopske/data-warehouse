-- source: stg_gin_electronic_equip_sec3_sch  pk: gelss_code
SELECT
  gelss_code,
  gelss_ipu_code,
  gelss_insured_item,
  gelss_daily_limit,
  gelss_mtly_limit,
  gelss_sum_insured,
  gelss_indemnity_prd,
  gelss_time_excess,
  gelss_deductible_yn,
  gelss_item_no,
  gelss_itemno,
  gelss_qr_code,
  gelss_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gelss_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_electronic_equip_sec3_sch') }}
ORDER BY gelss_code, valid_from
