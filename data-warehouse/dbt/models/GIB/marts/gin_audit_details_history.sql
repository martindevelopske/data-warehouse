-- source: stg_gin_audit_details  pk: ad_code
SELECT
  ad_code,
  ad_usr_code,
  ad_aa_code,
  ad_table_code,
  ad_date_time,
  ad_dml_type,
  ad_what_it_was,
  ad_what_it_is,
  ad_prev_data,
  ad_new_data,
  ad_table_cols,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ad_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_audit_details') }}
ORDER BY ad_code, valid_from
