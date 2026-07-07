-- source: stg_tqc_org_division_levels  pk: odl_code
SELECT
  odl_code,
  odl_dlt_code,
  odl_desc,
  odl_ranking,
  odl_type,
  odl_allocate,
  odl_receive_props,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY odl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_org_division_levels') }}
ORDER BY odl_code, valid_from
