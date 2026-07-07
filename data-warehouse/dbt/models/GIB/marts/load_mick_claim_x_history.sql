-- source: stg_load_mick_claim_x  pk: claimno
SELECT
  claimno,
  polno,
  class,
  dateofaccident,
  dateclaimnotified,
  costtodate,
  latestestimate,
  description,
  paidextodate,
  osextodate,
  salvagetodate,
  recoveredtodate,
  peril,
  retention,
  kenyare,
  qst,
  fstsup,
  secsup,
  facre,
  tot_ri_pct,
  a_per_code,
  a_client_prp_code,
  a_client_sht_desc,
  a_insd_prp_code,
  a_insd_prp_sht_desc,
  a_pro_code,
  a_pro_sht_desc,
  a_pol_policy_no,
  a_pol_batch_no,
  a_pol_ren_endos_no,
  a_property_id,
  a_ipu_code,
  a_ipu_id,
  a_covt_code,
  a_covt_sht_desc,
  a_brn_code,
  forload,
  a_brn_sht_desc,
  a_scl_code,
  uwyr,
  a_polin_code,
  a_cur_code,
  a_cur_symbol,
  a_agnt_code,
  a_agnt_sht_desc,
  a_incept_yr,
  a_incept_dt,
  a_per_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claimno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_mick_claim_x') }}
ORDER BY claimno, valid_from
