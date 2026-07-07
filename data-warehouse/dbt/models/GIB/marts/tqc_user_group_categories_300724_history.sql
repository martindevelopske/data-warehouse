-- source: stg_tqc_user_group_categories_300724  pk: usr_code
SELECT
  usr_code,
  usr_group_type,
  usr_type_sht_desc,
  usr_id_serial_format,
  usr_branch_code,
  usr_type_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_group_categories_300724') }}
ORDER BY usr_code, valid_from
