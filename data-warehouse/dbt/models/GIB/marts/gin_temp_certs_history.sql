-- source: stg_gin_temp_certs  pk: tmpc_cert_no
SELECT
  tmpc_cert_no,
  tmpc_type,
  tmpc_cert_year,
  tmpc_agnt_agent_code,
  tmpc_agnt_sht_desc,
  tmpc_cer_code,
  tmpc_agc_code,
  tmpc_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tmpc_cert_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_certs') }}
ORDER BY tmpc_cert_no, valid_from
