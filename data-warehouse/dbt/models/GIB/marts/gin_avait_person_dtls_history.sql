-- source: stg_gin_avait_person_dtls  pk: apd_code
SELECT
  apd_code,
  apd_ipu_code,
  apd_description,
  apd_occupation,
  apd_sum_insured,
  apd_dob_date,
  apd_item_no,
  apd_proposal_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY apd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_avait_person_dtls') }}
ORDER BY apd_code, valid_from
