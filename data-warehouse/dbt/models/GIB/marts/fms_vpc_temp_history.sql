-- source: stg_fms_vpc_temp  pk: vcb_dt
SELECT
  vcb_dt,
  vpc_no,
  vgl_ref,
  narrative,
  description,
  brnch,
  bal,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vcb_dt ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_vpc_temp') }}
ORDER BY vcb_dt, valid_from
