-- source: stg_gin_claim_status_mngt  pk: csm_code
SELECT
  csm_code,
  csm_cmb_claim_no,
  csm_status,
  csm_status_date,
  csm_done_by,
  csm_clmrev_ggt_trans_no,
  csm_clmrev_code,
  csm_trans_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY csm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_status_mngt') }}
ORDER BY csm_code, valid_from
