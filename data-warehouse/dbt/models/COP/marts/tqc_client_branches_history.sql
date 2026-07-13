-- source: stg_tqc_client_branches  pk: tcb_code
SELECT
  tcb_code,
  tcb_clnt_code,
  tcb_sht_desc,
  tcb_name,
  tcb_cou_code,
  tcb_sts_code,
  tcb_twn_code,
  tcb_physical_address,
  tcb_postal_address,
  tcb_postal_code,
  tcb_email,
  tcb_landline_number,
  tcb_phone_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tcb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_branches') }}
ORDER BY tcb_code, valid_from
