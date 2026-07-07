-- source: stg_aki_court_cases_tb  pk: court_name
SELECT
  court_name,
  case_no,
  gcc_award_date,
  gcc_awarded_amount,
  paid,
  appealed_case,
  gcc_recommend,
  judgement_given,
  claimant_doctor,
  auctioneer_dtls,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY court_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_court_cases_tb') }}
ORDER BY court_name, valid_from
