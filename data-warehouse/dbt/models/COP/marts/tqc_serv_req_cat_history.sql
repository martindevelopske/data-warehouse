-- source: stg_tqc_serv_req_cat  pk: tsrc_code
SELECT
  tsrc_code,
  tsrc_name,
  tsrc_validity,
  tsrc_usr_code,
  tsrc_brn_code,
  tsrc_srt_code,
  tsrc_default,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsrc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_serv_req_cat') }}
ORDER BY tsrc_code, valid_from
