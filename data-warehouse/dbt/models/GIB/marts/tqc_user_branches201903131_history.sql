-- source: stg_tqc_user_branches201903131  pk: usb_code
SELECT
  usb_code,
  usb_brn_code,
  usb_usr_code,
  usb_status,
  usb_dflt_brn,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_branches201903131') }}
ORDER BY usb_code, valid_from
