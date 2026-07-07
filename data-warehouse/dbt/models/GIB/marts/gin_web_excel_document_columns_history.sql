-- source: stg_gin_web_excel_document_columns  pk: gdc_code
SELECT
  gdc_code,
  gdc_gd_code,
  gdc_name,
  gdc_object_name,
  gdc_data_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gdc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_excel_document_columns') }}
ORDER BY gdc_code, valid_from
