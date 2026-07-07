-- source: stg_gin_ren_facre_cessions  pk: fc_code
SELECT
  fc_code,
  fc_agnt_agent_code,
  fc_amount,
  fc_wef,
  fc_ipu_code,
  fc_agent_sht_desc,
  fc_rate,
  fc_comm_rate,
  fc_comm_amt,
  fc_don_by,
  fc_dc_no,
  fc_prem_amt,
  fc_pol_batch_no,
  fc_uwyr,
  fc_ggt_tran_no,
  fc_tran_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_facre_cessions') }}
ORDER BY fc_code, valid_from
