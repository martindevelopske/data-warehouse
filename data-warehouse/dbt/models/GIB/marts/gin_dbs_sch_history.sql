-- source: stg_gin_dbs_sch  pk: dbs_code
SELECT
  dbs_code,
  dbs_ipu_code,
  dbs_beneficiary_name,
  dbs_relationship,
  dbs_date_of_brth,
  dbs_split_pct,
  dbs_item_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dbs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dbs_sch') }}
ORDER BY dbs_code, valid_from
