-- source: stg_gin_temp_trans  pk: session_id
SELECT
  session_id,
  ipu_code,
  polin_code,
  prp_code,
  pol_batch_no,
  ipu_status,
  ipu_action_type,
  ipu_cert_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY session_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_trans') }}
ORDER BY session_id, valid_from
