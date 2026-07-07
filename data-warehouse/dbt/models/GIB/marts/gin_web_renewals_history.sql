-- source: stg_gin_web_renewals  pk: webr_trans_id
SELECT
  webr_trans_id,
  webr_policy_no,
  webr_pol_batch_no,
  webr_ren_wef_dt,
  webr_ren_wet_dt,
  web_ren_wet_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY webr_trans_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_renewals') }}
ORDER BY webr_trans_id, valid_from
