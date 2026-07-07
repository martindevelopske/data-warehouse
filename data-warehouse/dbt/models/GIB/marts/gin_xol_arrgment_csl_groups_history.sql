-- source: stg_gin_xol_arrgment_csl_groups  pk: xolcg_code
SELECT
  xolcg_code,
  xolcg_xas_code,
  xolcg_group_name,
  xolcg_csl_from,
  xolcg_csl_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolcg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_arrgment_csl_groups') }}
ORDER BY xolcg_code, valid_from
