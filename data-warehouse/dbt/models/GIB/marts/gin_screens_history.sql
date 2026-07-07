-- source: stg_gin_screens  pk: screen_code
SELECT
  screen_code,
  screen_desc,
  screen_help_content,
  screen_level,
  screen_name,
  screen_title,
  screen_risk_report_name,
  screen_pol_schedule,
  screen_type,
  screen_sch_report_name,
  screen_endorse_schedule,
  screen_rsknote_name,
  screen_rnwl_certs,
  screen_rnwl_notc,
  screen_sched_required,
  screen_fleet_name,
  screen_cert_report_name,
  screen_pol_doc_name,
  screen_pol_doc_rsknote_name,
  screen_id,
  screen_show_default_risks,
  screen_no_of_risks,
  screen_show_si,
  screen_json_data,
  screen_rsknote_name_xml,
  screen_version,
  screen_organization_code,
  screen_coversumm_name,
  screen_clm_sch_report,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY screen_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_screens') }}
ORDER BY screen_code, valid_from
