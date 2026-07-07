-- source: stg_gin_clms_authorizations  pk: gca_code
SELECT
  gca_code,
  gca_spsal_code,
  gca_sprsa_code,
  gca_level,
  gca_tot_levels,
  gca_authorized,
  gca_authorized_date,
  gca_authorized_usr_code,
  gca_cmb_claim_no,
  gca_ggt_trans_no,
  gca_approver_id,
  gca_approver_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clms_authorizations') }}
ORDER BY gca_code, valid_from
