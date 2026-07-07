-- source: stg_hte_tqc_sys_process_areas  pk: rn_
SELECT
  rn_,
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
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_sys_process_areas') }}
ORDER BY rn_, valid_from
