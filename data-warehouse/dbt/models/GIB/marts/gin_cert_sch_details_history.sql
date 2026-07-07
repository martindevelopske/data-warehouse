-- source: stg_gin_cert_sch_details  pk: csd_cs_schedule_no
SELECT
  csd_cs_schedule_no,
  csd_ipu_property_id,
  csd_cert_no,
  csd_cert_wef,
  csd_cert_wet,
  csd_issue_date,
  csd_status,
  csd_ct_code,
  csd_ct_sht_desc,
  csd_pro_code,
  csd_pro_sht_desc,
  csd_cer_code,
  csd_cer_lot_id,
  csd_ipu_id,
  csd_pol_policy_no,
  csd_ren_endos_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY csd_cs_schedule_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_sch_details') }}
ORDER BY csd_cs_schedule_no, valid_from
