-- source: stg_fc_logs_fr3  pk: mtran_no_old
SELECT
  mtran_no_old,
  mtran_no_new,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtran_no_old ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fc_logs_fr3') }}
ORDER BY mtran_no_old, valid_from
