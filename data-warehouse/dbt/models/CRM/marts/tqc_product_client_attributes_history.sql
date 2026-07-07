-- source: stg_tqc_product_client_attributes  pk: pca_code
SELECT
  pca_code,
  pca_tpa_code,
  pca_tca_code,
  pca_min_value,
  pca_max_value,
  pca_fixed_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_product_client_attributes') }}
ORDER BY pca_code, valid_from
