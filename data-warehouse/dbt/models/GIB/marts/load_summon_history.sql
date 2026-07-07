-- source: stg_load_summon  pk: claim_number
SELECT
  claim_number,
  case_number,
  plaintiff,
  defendant,
  filed_by,
  date_allocated,
  person_allocated,
  date_dealt_with,
  advocate_appointed,
  nature_of_case,
  reserve,
  input_in_dms,
  pk,
  loaded,
  error,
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
FROM {{ ref('stg_load_summon') }}
ORDER BY claim_number, valid_from
