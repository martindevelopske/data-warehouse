-- source: stg_temp_ik2  pk: prcode
SELECT
  prcode,
  pr_pol_batch_no,
  trndate,
  tob,
  endno,
  agency,
  pdt,
  policy,
  client,
  sclprem,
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
FROM {{ ref('stg_temp_ik2') }}
ORDER BY prcode, valid_from
