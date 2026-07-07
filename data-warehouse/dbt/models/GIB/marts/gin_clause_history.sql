-- source: stg_gin_clause  pk: cls_code
SELECT
  cls_code,
  cls_sht_desc,
  cls_heading,
  cls_wording,
  cls_type,
  cls_editable,
  cls_current,
  cls_wordings,
  cls_lien,
  cls_ins,
  cls_edited_dt,
  cls_edited_by,
  cls_ordering,
  cls_version,
  cls_organization_code,
  cls_merge,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clause') }}
ORDER BY cls_code, valid_from
