-- source: stg_tqc_service_provider_types  pk: spt_code
SELECT
  spt_code,
  spt_sht_desc,
  spt_name,
  spt_status,
  spt_whtx_rate,
  spt_vat_rate,
  spt_suffixes,
  act_next_no,
  act_serial_format,
  spt_serial_format,
  spt_next_no,
  spt_created_by,
  spt_created_date,
  spt_modified_by,
  spt_modified_date,
  spt_category,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_service_provider_types') }}
ORDER BY spt_code, valid_from
