-- source: stg_tqc_prospect_sales_stages  pk: pss_code
SELECT
  pss_code,
  pss_sht_desc,
  pss_name,
  pss_description,
  pss_order,
  pss_status,
  pss_created_by,
  pss_created_date,
  pss_modified_by,
  pss_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pss_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_prospect_sales_stages') }}
ORDER BY pss_code, valid_from
