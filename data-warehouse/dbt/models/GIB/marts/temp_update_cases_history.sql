-- source: stg_temp_update_cases  pk: claim_no
SELECT
  claim_no,
  booked_date,
  loss_date,
  court_name,
  case_no,
  nature_of_claim,
  third_party_advocates,
  geminia_advocates,
  case_status,
  person_updating,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_update_cases') }}
ORDER BY claim_no, valid_from
