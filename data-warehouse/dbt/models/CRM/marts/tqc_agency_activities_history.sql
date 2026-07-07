-- source: stg_tqc_agency_activities  pk: aac_code
SELECT
  aac_code,
  aac_acty_code,
  aac_wef,
  aac_estimate_wet,
  aac_actual_wet,
  aac_remarks,
  aac_agn_code,
  aac_clnt_code,
  aac_spr_code,
  aac_sys_code,
  aac_mktr_agn_code,
  aac_by_code,
  aac_by_type,
  aac_reasons,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aac_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_activities') }}
ORDER BY aac_code, valid_from
