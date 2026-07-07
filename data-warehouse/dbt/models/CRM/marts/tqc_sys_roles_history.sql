-- source: stg_tqc_sys_roles  pk: srls_code
SELECT
  srls_code,
  srls_sys_code,
  srls_name,
  srls_crt_date,
  srls_sht_desc,
  srls_status,
  srls_created_by,
  srls_authorized_by,
  srls_authorized,
  srls_visible,
  srls_org_code,
  srls_edited_by,
  srls_created_date,
  srls_modified_date,
  srls_modified_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_roles') }}
ORDER BY srls_code, valid_from
