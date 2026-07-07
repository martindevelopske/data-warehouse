-- source: stg_gin_temp_clms_upload_data  pk: claim_no
SELECT
  claim_no,
  cmb_rejected,
  rejected_reason,
  rejected_amt,
  cmb_rejected_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_clms_upload_data') }}
ORDER BY claim_no, valid_from
