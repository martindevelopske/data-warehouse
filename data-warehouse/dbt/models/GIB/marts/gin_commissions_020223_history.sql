-- source: stg_gin_commissions_020223  pk: comm_code
SELECT
  comm_code,
  comm_trnt_code,
  comm_comm_rate,
  comm_wef,
  comm_wet,
  comm_scl_code,
  comm_act_code,
  comm_tl_lvl_code,
  comm_rate_desc,
  comm_division_factor,
  comm_rate_type,
  comm_range_from,
  comm_range_to,
  comm_application_lvl,
  comm_bind_code,
  comm_trans_code,
  comm_computed_on,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY comm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_commissions_020223') }}
ORDER BY comm_code, valid_from
