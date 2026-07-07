-- source: stg_tqc_user_attached_client_accounts  pk: uaclnta_code
SELECT
  uaclnta_code,
  uaclnta_usr_code,
  uaclnta_clna_code,
  uaclnta_clnty_type,
  uaclnta_assigned_date,
  uaclnta_assigned_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY uaclnta_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_attached_client_accounts') }}
ORDER BY uaclnta_code, valid_from
