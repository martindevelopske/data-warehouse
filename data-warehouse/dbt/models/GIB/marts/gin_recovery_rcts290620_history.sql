-- source: stg_gin_recovery_rcts290620  pk: rrc_code
SELECT
  rrc_code,
  rrc_claim_no,
  rrc_recovery_type,
  rrc_drcr,
  rrc_amount,
  rrc_received_from,
  rrc_received_by,
  rrc_receved_date,
  rrc_remarks,
  rrc_rct_no,
  rrc_brh_code,
  rrc_ggt_trans_no,
  rrc_gis_proces_date,
  rrc_gis_authorised,
  rrc_gis_auth_date,
  rrc_gis_auth_by,
  rrc_status,
  rrc_receipt_no,
  rrc_tran_type,
  rrc_cancelled,
  rrc_gis_auth_cancel_dt,
  rrc_gis_auth_cancel_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rrc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_recovery_rcts290620') }}
ORDER BY rrc_code, valid_from
