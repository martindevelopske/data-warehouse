-- source: stg_gin_cleaned_risks  pk: rsk_ipu_id
SELECT
  rsk_ipu_id,
  rsk_pol_policy_no,
  error,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rsk_ipu_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cleaned_risks') }}
ORDER BY rsk_ipu_id, valid_from
