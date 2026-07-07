-- source: stg_heritage_subcl_sections  pk: heri
SELECT
  heri,
  scl_code,
  scl_desc,
  sect_code,
  sect_sht_desc,
  sect_desc,
  new_desc,
  action,
  scl_coden,
  scl_descn,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY heri ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_heritage_subcl_sections') }}
ORDER BY heri, valid_from
