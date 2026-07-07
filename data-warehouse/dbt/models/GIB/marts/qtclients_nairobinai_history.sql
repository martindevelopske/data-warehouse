-- source: stg_qtclients_nairobinai  pk: qcclients_client_cod
SELECT
  qcclients_client_cod,
  qcclients____insured,
  qcclients_address_1_,
  qcclients_address2__,
  qcclients_address3__,
  qcclients_address4__,
  qcclients_address5,
  qcclients_phone1____,
  qcclients_phone2____,
  qcclients_fax,
  qcclients_email_____,
  qcclients_pin,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qcclients_client_cod ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_qtclients_nairobinai') }}
ORDER BY qcclients_client_cod, valid_from
