-- source: stg_tqc_leads_activities  pk: lacts_code
SELECT
  lacts_code,
  lacts_lds_code,
  lacts_act_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lacts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_leads_activities') }}
ORDER BY lacts_code, valid_from
