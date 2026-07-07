-- source: stg_tqc_agencies_classes  pk: agnc_class_code
SELECT
  agnc_class_code,
  agnc_class_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnc_class_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agencies_classes') }}
ORDER BY agnc_class_code, valid_from
