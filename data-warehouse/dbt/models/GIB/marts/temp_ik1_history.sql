-- source: stg_temp_ik1  pk: prcode
SELECT
  prcode,
  rskrg_tran_type,
  batch,
  endorse,
  policy,
  sclprem,
  sclbcom,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_ik1') }}
ORDER BY prcode, valid_from
