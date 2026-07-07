-- source: stg_tqc_serv_req_ecalations  pk: sre_code
SELECT
  sre_code,
  sre_srt_code,
  sre_lvl_duration,
  sre_lvl_one_assignee,
  sre_lvl_two_duration,
  sre_lvl_two_assignee,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sre_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_serv_req_ecalations') }}
ORDER BY sre_code, valid_from
