-- source: stg_tqc_system_rpt_tmplates  pk: srpt_code
SELECT
  srpt_code,
  srpt_sys_code,
  srpt_name,
  srpt_description,
  srpt_data_file,
  srpt_applctn_level,
  srpt_active,
  srpt_sys_xml,
  srpt_sys_tmp,
  srpt_cus_xml,
  srpt_cus_tmp,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_rpt_tmplates') }}
ORDER BY srpt_code, valid_from
