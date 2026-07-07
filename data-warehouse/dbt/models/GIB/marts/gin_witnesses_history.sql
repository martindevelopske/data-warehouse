-- source: stg_gin_witnesses  pk: wtn_code
SELECT
  wtn_code,
  wtn_cmb_claim_no,
  wtn_surname,
  wtn_other_names,
  wtn_id_no,
  wtn_age,
  wtn_occupation,
  wtn_phone,
  wtn_address,
  wtn_town,
  wtn_statement,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wtn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_witnesses') }}
ORDER BY wtn_code, valid_from
