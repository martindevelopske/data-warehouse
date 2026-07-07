-- source: stg_gin_web_quot_sched_tables  pk: wqt_table_name
SELECT
  wqt_table_name,
  wqt_qr_name,
  wqt_qr_code,
  wqt_ipu_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wqt_table_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_quot_sched_tables') }}
ORDER BY wqt_table_name, valid_from
