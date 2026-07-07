-- source: stg_v_sales_channel_tbl  pk: policyno
SELECT
  policyno,
  uwyr,
  tob,
  stype,
  intermediary,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policyno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_v_sales_channel_tbl') }}
ORDER BY policyno, valid_from
