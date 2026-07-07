-- source: stg_gin_web_binder_map  pk: gwb_bind_code
SELECT
  gwb_bind_code,
  gwb_bind_name,
  gwb_insurer_code,
  gwb_apply_special_rates,
  gwb_bind_img_url,
  gwb_binder_description,
  gwb_binder_covt_code,
  gwb_binder_details,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gwb_bind_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_binder_map') }}
ORDER BY gwb_bind_code, valid_from
