-- source: stg_gin_running_jobs  pk: rj_code
SELECT
  rj_code,
  rj_desc,
  rj_ref_no,
  rj_other_ref,
  rj_start_from,
  rj_end_at,
  rj_user,
  rj_log_id,
  rj_index,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rj_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_running_jobs') }}
ORDER BY rj_code, valid_from
