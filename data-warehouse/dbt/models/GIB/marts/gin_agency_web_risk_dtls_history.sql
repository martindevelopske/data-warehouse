-- source: stg_gin_agency_web_risk_dtls  pk: awrd_code
SELECT
  awrd_code,
  awrd_table_name,
  awrd_table_seq,
  awrd_table_prefix,
  awrd_ipu_code,
  awrd_column_names,
  awrd_column_values,
  awrd_brk_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_risk_dtls') }}
ORDER BY awrd_code, valid_from
