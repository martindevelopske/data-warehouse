-- source: stg_tqc_sys_process_areas18102019  pk: sprca_code
SELECT
  sprca_code,
  sprca_sprc_code,
  sprca_area,
  sprca_sht_desc,
  sprca_visible,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_process_areas18102019') }}
ORDER BY sprca_code, valid_from
