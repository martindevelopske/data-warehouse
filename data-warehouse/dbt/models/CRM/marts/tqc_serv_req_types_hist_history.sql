-- source: stg_tqc_serv_req_types_hist  pk: srt_code
SELECT
  srt_code,
  srt_sht_desc,
  srt_desc,
  srt_reason_for_change,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_serv_req_types_hist') }}
ORDER BY srt_code, valid_from
