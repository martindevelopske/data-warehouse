-- source: stg_tqc_sys_rpt_parametersbkp  pk: rptp_code
SELECT
  rptp_code,
  rptp_rpt_code,
  rptp_param_name,
  rptp_param_desc,
  rptp_param_prompt,
  rptp_param_type,
  rptp_parent_code,
  rptp_query,
  rptp_param_clause,
  rptp_user_required,
  rptp_child_code,
  rptp_param_active,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rptp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_rpt_parametersbkp') }}
ORDER BY rptp_code, valid_from
