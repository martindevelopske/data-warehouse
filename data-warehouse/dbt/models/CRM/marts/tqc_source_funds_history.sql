-- source: stg_tqc_source_funds  pk: sou_code
SELECT
  sou_code,
  sou_name,
  sou_created_by,
  sou_created_date,
  sou_modified_by,
  sou_modified_date,
  sou_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sou_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_source_funds') }}
ORDER BY sou_code, valid_from
