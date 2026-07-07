-- source: stg_gin_endors_dtls  pk: edt_code
SELECT
  edt_code,
  edt_pol_batch_no,
  edt_pol_policy_no,
  edt_item,
  edt_desc,
  edt_desc1,
  edt_desc2,
  edt_limit_amt,
  edt_item_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY edt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_endors_dtls') }}
ORDER BY edt_code, valid_from
