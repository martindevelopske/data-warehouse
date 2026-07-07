-- source: stg_gin_pa_beneficiary_sch  pk: paben_code
SELECT
  paben_code,
  paben_ipu_code,
  paben_beneficiary,
  paben_addr,
  paben_dob,
  paben_ben_relation,
  paben_persn_covrd,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY paben_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pa_beneficiary_sch') }}
ORDER BY paben_code, valid_from
