-- source: stg_tqc_client_ownership_dtls  pk: own_code
SELECT
  own_code,
  own_tpa_code,
  own_id_number,
  own_name,
  own_contact_person_phone,
  own_percent_ownership,
  own_created_by,
  own_created_date,
  own_modified_by,
  own_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY own_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_ownership_dtls') }}
ORDER BY own_code, valid_from
