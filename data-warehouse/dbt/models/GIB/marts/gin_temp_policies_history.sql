-- source: stg_gin_temp_policies  pk: policy_no
SELECT
  policy_no,
  vehicle,
  reg_no,
  chassis,
  risk_wef_dt,
  risk_wet_dt,
  comments,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_policies') }}
ORDER BY policy_no, valid_from
