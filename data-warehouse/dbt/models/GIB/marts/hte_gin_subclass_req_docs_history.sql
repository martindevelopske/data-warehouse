-- source: stg_hte_gin_subclass_req_docs  pk: rn_
SELECT
  rn_,
  sclrd_code,
  sclrd_rdoc_id,
  sclrd_scl_code,
  sclrd_sspr_code,
  sclrd_wef,
  sclrd_wet,
  sclrd_mandtry,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_subclass_req_docs') }}
ORDER BY rn_, valid_from
