-- source: stg_gin_pol_stp_data_loaded  pk: psd_agnt_policy_id
SELECT
  psd_agnt_policy_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY psd_agnt_policy_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_stp_data_loaded') }}
ORDER BY psd_agnt_policy_id, valid_from
