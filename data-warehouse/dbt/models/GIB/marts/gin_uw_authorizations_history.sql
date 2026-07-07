-- source: stg_gin_uw_authorizations  pk: gua_code
SELECT
  gua_code,
  gua_spsal_code,
  gua_sprsa_code,
  gua_level,
  gua_tot_levels,
  gua_authorized,
  gua_authorized_date,
  gua_authorized_usr_code,
  gua_pol_batch_no,
  gua_ggt_trans_no,
  gua_approver_id,
  gua_approver_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gua_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_uw_authorizations') }}
ORDER BY gua_code, valid_from
