-- source: stg_gin_web_categ_prods  pk: wprodc_id
SELECT
  wprodc_id,
  wprodc_code,
  wprodc_ref_code,
  wprodc_scl_code,
  wprodc_sht_desc,
  wprodc_is_package,
  wprodc_desc,
  wprodc_brochure_url,
  wprodc_comparison_type,
  wprodc_is_flexi,
  wprodc_title,
  wprodc_proposal_document,
  wprodc_tax_inclusive,
  wprodc_unwr_scr_code,
  wprodc_nav_url,
  wprodc_order,
  wprodc_brochure_file,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wprodc_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_categ_prods') }}
ORDER BY wprodc_id, valid_from
