-- source: stg_gin_log_web_responses  pk: res_code
SELECT
  res_code,
  res_desc,
  res_ref_no,
  res_date,
  res_type,
  res_pol_batch_no,
  res_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY res_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_log_web_responses') }}
ORDER BY res_code, valid_from
