-- source: stg_cfc_pa_remapped_cfcnos  pk: cfcno
SELECT
  cfcno,
  policyno_bad,
  policyno_now,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfcno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_pa_remapped_cfcnos') }}
ORDER BY cfcno, valid_from
