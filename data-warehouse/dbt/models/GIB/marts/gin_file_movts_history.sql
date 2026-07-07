-- source: stg_gin_file_movts  pk: fmvt_code
SELECT
  fmvt_code,
  fmvt_film_file_no,
  fmvt_from_user,
  fmvt_from_dept,
  fmvt_date,
  fmvt_to_user,
  fmvt_to_dept,
  fmvt_user,
  fmvt_remarks,
  fmvt_handling_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fmvt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_file_movts') }}
ORDER BY fmvt_code, valid_from
