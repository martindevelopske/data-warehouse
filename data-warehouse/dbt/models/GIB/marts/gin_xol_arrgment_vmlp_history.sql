-- source: stg_gin_xol_arrgment_vmlp  pk: xolvm_code
SELECT
  xolvm_code,
  xolvm_xas_code,
  xolvm_vmlp_name,
  xolvm_capacity,
  xolvm_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolvm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_arrgment_vmlp') }}
ORDER BY xolvm_code, valid_from
