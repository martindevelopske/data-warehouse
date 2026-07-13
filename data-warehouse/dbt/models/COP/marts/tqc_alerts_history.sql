-- source: stg_tqc_alerts  pk: alrts_code
SELECT
  alrts_code,
  alrts_alrt_code,
  alrts_sys_code,
  alrts_agn_code,
  alrts_clnt_code,
  alrts_description,
  alrts_date,
  alrts_period,
  alrts_user_code,
  alrts_dest_code,
  alrts_dest_type,
  alrts_sht_desc,
  alrts_status,
  alrts_msgt_code,
  alrts_screen,
  alrts_prepared_by,
  alrts_prepare_date,
  alrts_quot_code,
  alrts_quot_no,
  alrts_pol_batch_no,
  alrts_pol_policy_no,
  alrts_claim_no,
  alrts_to_send_date,
  alrts_email_code,
  alrts_ddd_code,
  alrts_ddh_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY alrts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_alerts') }}
ORDER BY alrts_code, valid_from
