-- source: stg_cfcpol_map_heripol  pk: heripol
SELECT
  heripol,
  heriagt,
  cfcagt,
  cfccom,
  cfcfreq,
  cfcmode,
  cfcinst,
  cfcinstac,
  cfcpol,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY heripol ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfcpol_map_heripol') }}
ORDER BY heripol, valid_from
