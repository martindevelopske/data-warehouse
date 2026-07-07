-- source: stg_gin_clm_observations  pk: co_reg_clmt_code
SELECT
  co_reg_clmt_code,
  co_obsv_date,
  cs_observation,
  co_status,
  co_cmb_claim_no,
  co_observation,
  co_action_by,
  co_code,
  co_ggt_trans_no,
  co_remnd_date,
  co_ucla_code,
  co_ucls_code,
  co_prepared_by,
  co_peril_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY co_reg_clmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_observations') }}
ORDER BY co_reg_clmt_code, valid_from
