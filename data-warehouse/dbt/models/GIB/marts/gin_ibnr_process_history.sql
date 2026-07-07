-- source: stg_gin_ibnr_process  pk: ibnr_code
SELECT
  ibnr_code,
  ibnr_batch_no,
  ibnr_type,
  ibnr_provision_pct,
  ibnr_cla_code,
  ibnr_scl_code,
  ibnr_from_dt,
  ibnr_to_dt,
  ibnr_bf_grs_os,
  ibnr_bf_man_os,
  ibnr_bf_quota_os,
  ibnr_bf_fstsup_os,
  ibnr_bf_secsup_os,
  ibnr_bf_facre_os,
  ibnr_bf_own_os,
  ibnr_done_by,
  ibnr_done_date,
  ibnr_auth_by,
  ibnr_auth_date,
  ibnr_authorized,
  ibnr_brn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ibnr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ibnr_process') }}
ORDER BY ibnr_code, valid_from
