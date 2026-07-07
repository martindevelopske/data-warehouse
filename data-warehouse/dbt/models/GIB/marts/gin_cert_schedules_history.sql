-- source: stg_gin_cert_schedules  pk: cs_schedule_no
SELECT
  cs_schedule_no,
  cs_agnt_sht_desc,
  cs_brn_code,
  cs_brn_sht,
  cs_receive_date,
  cs_upload_date,
  cs_recv_by,
  cs_agnt_agent_code,
  cs_agc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cs_schedule_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_schedules') }}
ORDER BY cs_schedule_no, valid_from
