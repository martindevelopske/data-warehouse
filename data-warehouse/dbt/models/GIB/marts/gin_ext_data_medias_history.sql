-- source: stg_gin_ext_data_medias  pk: edm_code
SELECT
  edm_code,
  edm_item_code,
  edm_qty,
  edm_media_type,
  edm_data_type,
  edm_bakup_source,
  edm_bakup_loc,
  edm_bakup_cost,
  edm_edp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY edm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ext_data_medias') }}
ORDER BY edm_code, valid_from
