-- source: stg_tqc_comments  pk: cmnt_code
SELECT
  cmnt_code,
  cmnt_prp_code,
  cmnt_comment,
  cmnt_status,
  cmnt_by,
  cmnt_date,
  cmnt_wef,
  cmnt_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_comments') }}
ORDER BY cmnt_code, valid_from
