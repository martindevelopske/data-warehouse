-- source: stg_tex_policy_taxes  pk: ptx_pol_batch_no
SELECT
  ptx_pol_batch_no,
  ptx_endos_diff_amt,
  ptx_trac_trnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ptx_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_policy_taxes') }}
ORDER BY ptx_pol_batch_no, valid_from
