-- source: stg_authorization_roles  pk: arol_id
SELECT
  arol_id,
  arol_name,
  arol_debit_limit,
  arol_credit_limit,
  arol_appl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY arol_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_authorization_roles') }}
ORDER BY arol_id, valid_from
