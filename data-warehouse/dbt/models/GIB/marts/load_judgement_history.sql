-- source: stg_load_judgement  pk: claim_number
SELECT
  claim_number,
  case_number,
  plaintiff,
  defendant,
  date_allocated,
  ay_lapse_date,
  person_allocated,
  nature_of_case,
  date_dealt_wi,
  action_taken,
  dms_uploaded,
  date_paid,
  amount_paid,
  advocate_paid,
  costs,
  legal_fees_paid,
  our_advocate,
  load,
  pk,
  errormsg,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claim_number ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_judgement') }}
ORDER BY claim_number, valid_from
