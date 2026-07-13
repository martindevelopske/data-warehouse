-- source: stg_tqc_user_absenteeism  pk: tqua_id
SELECT
  tqua_id,
  tqua_usr_code,
  tqua_wef,
  tqua_wet,
  tqua_reason,
  tqua_std_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tqua_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_absenteeism') }}
ORDER BY tqua_id, valid_from
