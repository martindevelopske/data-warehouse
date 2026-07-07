-- source: stg_temp_state  pk: ggtno
SELECT
  ggtno,
  tob,
  ty,
  accode,
  policy,
  endno,
  prem,
  tl,
  sd,
  ext,
  bcom,
  wht,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ggtno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_state') }}
ORDER BY ggtno, valid_from
