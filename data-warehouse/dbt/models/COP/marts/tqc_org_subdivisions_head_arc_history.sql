-- source: stg_tqc_org_subdivisions_head_arc  pk: odh_code
SELECT
  odh_code,
  odh_osd_code,
  odh_osd_div_head_agn_code,
  odh_wef_date,
  odh_wet_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY odh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_org_subdivisions_head_arc') }}
ORDER BY odh_code, valid_from
