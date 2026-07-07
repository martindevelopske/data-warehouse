-- source: stg_gin_xol_trt_broker_reinsurers  pk: xtrbr_xolp_code
SELECT
  xtrbr_xolp_code,
  xtrbr_agnt_agent_code,
  xtrbr_agnt_sht_desc,
  xtrbr_xols_code,
  xtrbr_uw_year,
  xtrbr_comp_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xtrbr_xolp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_trt_broker_reinsurers') }}
ORDER BY xtrbr_xolp_code, valid_from
