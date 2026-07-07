-- source: stg_api_master_risk_sch_dtls  pk: mrd_code
SELECT
  mrd_code,
  mrd_table_name,
  mrd_table_seq,
  mrd_table_prefix,
  mrd_ipu_id,
  mrd_column_names,
  mrd_column_values,
  mrd_status,
  mrd_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_master_risk_sch_dtls') }}
ORDER BY mrd_code, valid_from
