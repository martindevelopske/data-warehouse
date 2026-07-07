-- source: stg_gin_workmens_comp_props  pk: wcp_code
SELECT
  wcp_code,
  wcp_law,
  wcp_law_obliged,
  wcp_machinery,
  wcp_boilers,
  wcp_prem_sec,
  wcp_chemicals,
  wcp_radio_active_sub,
  wcp_pol_type,
  wcp_ipp_code,
  wcp_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wcp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_workmens_comp_props') }}
ORDER BY wcp_code, valid_from
