-- source: stg_tqc_entity_activities  pk: eact_code
SELECT
  eact_code,
  eact_type,
  eact_subject,
  eact_owner_code,
  eact_due_date,
  eact_status,
  eact_body,
  eact_account_code,
  eact_created_by,
  eact_created_date,
  eact_modified_by,
  eact_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eact_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_entity_activities') }}
ORDER BY eact_code, valid_from
