-- source: stg_tqc_dep_incident_types  pk: depict_code
SELECT
  depict_code,
  depict_inct_code,
  depict_inct_sht_desc,
  depict_dep_code,
  depict_idep_code,
  depict_priority_lvl,
  depict_esc_days,
  depict_close_days,
  depict_escalate,
  depict_send_email,
  depict_default_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY depict_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_dep_incident_types') }}
ORDER BY depict_code, valid_from
