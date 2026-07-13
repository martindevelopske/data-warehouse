-- source: stg_hte_gin_clause  pk: rn_
SELECT
  rn_,
  cls_code,
  cls_editable,
  cls_heading,
  cls_sht_desc,
  cls_type,
  cls_wording,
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
FROM {{ ref('stg_cop_hte_gin_clause') }}
ORDER BY rn_, valid_from
