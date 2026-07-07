-- source: stg_tqc_evolve_roles  pk: er_id
SELECT
  er_id,
  er_name,
  er_dep_code,
  er_status,
  er_desc,
  er_created_by,
  er_created_at,
  er_updated_by,
  er_updated_at,
  er_type,
  er_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY er_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_evolve_roles') }}
ORDER BY er_id, valid_from
