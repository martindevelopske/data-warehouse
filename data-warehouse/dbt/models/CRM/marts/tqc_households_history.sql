-- source: stg_tqc_households  pk: hh_id
SELECT
  hh_id,
  hh_name,
  hh_head,
  hh_created_by,
  hh_date_created,
  hh_category,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hh_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_households') }}
ORDER BY hh_id, valid_from
