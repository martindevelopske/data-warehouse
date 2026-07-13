-- source: stg_hte_tqc_source_funds  pk: rn_
SELECT
  rn_,
  sou_code,
  sou_created_date,
  sou_modified_date,
  sou_org_code,
  sou_created_by,
  sou_modified_by,
  sou_name,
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
FROM {{ ref('stg_hte_tqc_source_funds') }}
ORDER BY rn_, valid_from
