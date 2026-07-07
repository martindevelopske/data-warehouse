-- source: stg_load_clm_scl  pk: a_cmb_pol_batch_no
SELECT
  a_cmb_pol_batch_no,
  a_cmb_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY a_cmb_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_clm_scl') }}
ORDER BY a_cmb_pol_batch_no, valid_from
