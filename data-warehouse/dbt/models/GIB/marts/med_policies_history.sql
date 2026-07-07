-- source: stg_med_policies  pk: pol_id
SELECT
  pol_id,
  pol_number,
  pol_wef,
  pol_wet,
  pol_un_year,
  pol_inception_date,
  pol_clnt_id,
  pol_agnt_id,
  pol_bra_id,
  pol_total_premium,
  pol_prepared_by,
  pol_checked_by,
  pol_approved_by,
  pol_comment,
  pol_status,
  pol_coinsurance,
  pol_coinsurance_percent,
  pol_coinsurance_position,
  pol_coinsurance_fee,
  pol_commission_rate,
  pol_tot_population,
  pol_inhouse,
  pol_short_term,
  pol_renewable,
  pol_contact_person,
  pol_last_endorsement,
  pol_quo_id,
  pol_pgrp_id,
  pol_lapse_remark,
  pol_lapse_date,
  pol_lapse_by,
  pol_calculation_rate,
  pol_aims_policy_no,
  pol_serial,
  pol_doc,
  pol_doc_version,
  pol_open_cover,
  pol_member_prefix,
  pol_service_provi_panel,
  pol_business_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_med_policies') }}
ORDER BY pol_id, valid_from
