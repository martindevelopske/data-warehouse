-- source: stg_tqc_error_context  pk: errc_id
SELECT
  errc_id,
  errc_erri_id,
  errc_name,
  errc_value,
  errc_created_on,
  errc_created_by,
  errc_changed_on,
  errc_changed_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY errc_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_error_context') }}
ORDER BY errc_id, valid_from
