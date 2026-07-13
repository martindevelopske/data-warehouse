-- source: stg_tqc_inci_action_types  pk: icty_code
SELECT
  icty_code,
  icty_sht_desc,
  icty_desc,
  icty_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY icty_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_inci_action_types') }}
ORDER BY icty_code, valid_from
