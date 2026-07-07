-- source: stg_tqc_mode_of_identity  pk: moi_code
SELECT
  moi_code,
  moi_org_code,
  moi_name,
  moi_format,
  moi_format_error,
  moi_created_by,
  moi_created_date,
  moi_modified_by,
  moi_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY moi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_mode_of_identity') }}
ORDER BY moi_code, valid_from
