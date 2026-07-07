-- source: stg_gin_prp_update_tracking  pk: put_code
SELECT
  put_code,
  put_updated_by,
  put_fields_updated,
  put_date,
  put_prp_code,
  put_prev_data,
  put_updated_data,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY put_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prp_update_tracking') }}
ORDER BY put_code, valid_from
