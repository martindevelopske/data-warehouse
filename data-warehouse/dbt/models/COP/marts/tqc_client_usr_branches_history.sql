-- source: stg_tqc_client_usr_branches  pk: tcub_code
SELECT
  tcub_code,
  tcub_acwa_code,
  tcub_tcb_code,
  tcub_default,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tcub_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_usr_branches') }}
ORDER BY tcub_code, valid_from
