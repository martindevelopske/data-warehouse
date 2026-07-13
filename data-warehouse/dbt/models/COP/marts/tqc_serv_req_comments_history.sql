-- source: stg_tqc_serv_req_comments  pk: src_code
SELECT
  src_code,
  src_tsr_code,
  src_client_comment,
  src_solution,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY src_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_serv_req_comments') }}
ORDER BY src_code, valid_from
