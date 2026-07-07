-- source: stg_gin_treaty_slding_scale_comm  pk: tssc_code
SELECT
  tssc_code,
  tssc_rei_code,
  tssc_written_prem,
  tssc_outgoing_prem,
  tssc_incoming_prem,
  tssc_eanred_prem,
  tssc_claims_paid,
  tssc_incoming_loss,
  tssc_outgoing_loss,
  tssc_incurred_loss,
  tssc_loss_ratio,
  tssc_provsnal_comm,
  tssc_add_ref_comm,
  tssc_prepared_by,
  tssc_prepared_date,
  tssc_authorized,
  tssc_authorized_date,
  tssc_authorized_by,
  tssc_add_ref_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tssc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_slding_scale_comm') }}
ORDER BY tssc_code, valid_from
