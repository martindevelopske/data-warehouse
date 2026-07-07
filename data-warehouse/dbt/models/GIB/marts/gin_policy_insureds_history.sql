-- source: stg_gin_policy_insureds  pk: polin_code
SELECT
  polin_code,
  polin_pa,
  polin_pol_policy_no,
  polin_pol_ren_endos_no,
  polin_pol_batch_no,
  polin_category,
  polin_prp_code,
  polin_interested_parties,
  polin_new_insured,
  polin_comment,
  polin_pip_code,
  polin_endr_sub_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polin_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_insureds') }}
ORDER BY polin_code, valid_from
