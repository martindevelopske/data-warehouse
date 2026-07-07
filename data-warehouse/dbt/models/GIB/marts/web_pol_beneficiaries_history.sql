-- source: stg_web_pol_beneficiaries  pk: wpb_code
SELECT
  wpb_code,
  wpb_pol_batch_no,
  wpb_name,
  wpb_contact,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wpb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_web_pol_beneficiaries') }}
ORDER BY wpb_code, valid_from
