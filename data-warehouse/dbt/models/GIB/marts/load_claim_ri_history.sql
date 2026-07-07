-- source: stg_load_claim_ri  pk: claim_no
SELECT
  claim_no,
  initial_re_ri,
  paid_to_dt_ri,
  curr_reser_ri,
  typ,
  reins_ac,
  pcent,
  a_rei_code,
  a_trs_code,
  a_trs_sht_desc,
  a_yr,
  a_pol_batch_no,
  a_scl_code,
  a_trs_id,
  a_ta_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_claim_ri') }}
ORDER BY claim_no, valid_from
