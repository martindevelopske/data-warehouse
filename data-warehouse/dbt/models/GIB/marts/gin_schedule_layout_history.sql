-- source: stg_gin_schedule_layout  pk: gsch_code
SELECT
  gsch_code,
  gsch_pro_code,
  gsch_col1,
  gsch_col2,
  gsch_col3,
  gsch_col4,
  gsch_col5,
  gsch_col6,
  gsch_col7,
  gsch_col8,
  gsch_col9,
  gsch_col10,
  gsch_col11,
  gsch_col12,
  gsch_col13,
  gsch_col14,
  gsch_col15,
  gsch_col16,
  gsch_col17,
  gsch_col18,
  gsch_col19,
  gsch_col20,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsch_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_schedule_layout') }}
ORDER BY gsch_code, valid_from
