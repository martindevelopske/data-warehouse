-- source: stg_tqc_user_attached_client_types  pk: uaclty_code
SELECT
  uaclty_code,
  uaclty_usr_code,
  uaclty_clnty_code,
  uaclty_clnty_type,
  uaclty_assigned_date,
  uaclty_assigned_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY uaclty_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_attached_client_types') }}
ORDER BY uaclty_code, valid_from
