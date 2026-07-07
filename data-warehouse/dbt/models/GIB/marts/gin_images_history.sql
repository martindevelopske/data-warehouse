-- source: stg_gin_images  pk: img_code
SELECT
  img_code,
  img_type,
  img_date,
  img_record_date,
  img_pol_policy_no,
  img_image_path,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY img_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_images') }}
ORDER BY img_code, valid_from
