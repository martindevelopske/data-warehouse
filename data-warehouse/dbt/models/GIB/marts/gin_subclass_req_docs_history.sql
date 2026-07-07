-- source: stg_gin_subclass_req_docs  pk: sclrd_code
SELECT
  sclrd_code,
  sclrd_rdoc_id,
  sclrd_scl_code,
  sclrd_wef,
  sclrd_wet,
  sclrd_sspr_code,
  sclrd_mandtry,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sclrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subclass_req_docs') }}
ORDER BY sclrd_code, valid_from
