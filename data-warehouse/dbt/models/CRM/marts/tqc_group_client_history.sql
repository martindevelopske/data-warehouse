-- source: stg_tqc_group_client  pk: grp_code
SELECT
  grp_code,
  grp_name,
  grp_minimum,
  grp_maximum,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_group_client') }}
ORDER BY grp_code, valid_from
