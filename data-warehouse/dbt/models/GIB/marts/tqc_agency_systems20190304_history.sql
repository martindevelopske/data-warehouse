-- source: stg_tqc_agency_systems20190304  pk: asys_sys_code
SELECT
  asys_sys_code,
  asys_agn_code,
  asys_wef,
  asys_wet,
  asys_comment,
  asys_osd_code,
  asys_osd_id,
  asys_agn_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY asys_sys_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_systems20190304') }}
ORDER BY asys_sys_code, valid_from
