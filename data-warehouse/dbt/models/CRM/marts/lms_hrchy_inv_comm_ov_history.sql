-- source: stg_lms_hrchy_inv_comm_ov  pk: hico_code
SELECT
  hico_code,
  hico_pndpo_code,
  hico_rct_date,
  hico_agn_code,
  hico_ov_agn_code,
  hico_agnh_rank,
  hico_referring_agn_rank,
  hico_amt,
  hico_ov_comm_rate,
  hico_ov_comm_amt,
  hico_wht_rate,
  hico_wht_amt,
  hico_ov_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hico_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_lms_hrchy_inv_comm_ov') }}
ORDER BY hico_code, valid_from
