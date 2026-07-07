-- source: stg_gin_file_master  pk: film_file_no
SELECT
  film_file_no,
  film_file_desc,
  film_type,
  film_open_dt,
  film_location,
  film_location_dept,
  film_home_shelf_no,
  film_last_rviewdate,
  film_rview_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY film_file_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_file_master') }}
ORDER BY film_file_no, valid_from
