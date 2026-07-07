-- source: stg_gin_renewal_notice_dispatch  pk: grnd_code
SELECT
  grnd_code,
  grnd_pol_policy_no,
  grnd_pol_batch_no,
  grnd_pol_prp_code,
  grnd_pol_agn_code,
  grnd_date_prepared,
  grnd_status_sent,
  grnd_prp_type,
  grnd_prepared_by,
  grnd_pol_pro_code,
  grnd_brn_code,
  grnd_cur_code,
  grnd_pol_wef,
  grnd_pol_wet,
  grnd_prp_email,
  grnd_agn_email,
  grnd_pol_renewal_dt,
  grnd_pol_si_amnt,
  grnd_act_code,
  grnd_made_ready,
  grnd_batch_name,
  grnd_is_batch,
  grnd_comments,
  grnd_created_date,
  grnd_scheduled_date,
  grnd_status,
  grnd_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grnd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_renewal_notice_dispatch') }}
ORDER BY grnd_code, valid_from
