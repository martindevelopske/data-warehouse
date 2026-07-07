-- source: stg_gin_policy_elec_clnt_data  pk: pdc_code
SELECT
  pdc_code,
  pdc_sht_desc,
  pdc_surname,
  pdc_other_names,
  pdc_post_add,
  pdc_town,
  pdc_postal_code,
  pdc_country,
  pdc_tel1,
  pdc_tel2,
  pdc_fax,
  pdc_pol_batch_no,
  pdc_agnt_clnt_id,
  pdc_transfered,
  pdc_quot_code,
  pdc_endorsement_no,
  pdc_pol_policy_no,
  pdc_ped_code,
  pdc_lname,
  pdc_id_no,
  pdc_pin_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_elec_clnt_data') }}
ORDER BY pdc_code, valid_from
