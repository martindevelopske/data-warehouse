-- source: stg_tqc_required_docs  pk: rqd_code
SELECT
  rqd_code,
  rqd_spt_code,
  rqd_spta_code,
  rqd_sys_code,
  rqc_rdoc_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rqd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_required_docs') }}
ORDER BY rqd_code, valid_from
