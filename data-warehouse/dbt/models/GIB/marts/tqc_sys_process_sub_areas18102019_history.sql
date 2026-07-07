-- source: stg_tqc_sys_process_sub_areas18102019  pk: sprsa_code
SELECT
  sprsa_code,
  sprsa_sprca_code,
  sprsa_sprc_code,
  sprsa_sub_area,
  sprsa_type,
  sprsa_sht_desc,
  sprsa_default_usr_code,
  sprsa_visible,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprsa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_process_sub_areas18102019') }}
ORDER BY sprsa_code, valid_from
