-- source: stg_new_branches  pk: sort_code
SELECT
  sort_code,
  branch_desc,
  remarks,
  bbr_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sort_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_new_branches') }}
ORDER BY sort_code, valid_from
