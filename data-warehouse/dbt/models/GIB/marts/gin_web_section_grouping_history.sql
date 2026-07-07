-- source: stg_gin_web_section_grouping  pk: wsg_code
SELECT
  wsg_code,
  wsg_title,
  wsg_sect_code,
  wsg_order,
  wsg_should_change_premium,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wsg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_section_grouping') }}
ORDER BY wsg_code, valid_from
