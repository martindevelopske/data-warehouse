-- source: stg_gin_consultancy_pymts  pk: cop_code
SELECT
  cop_code,
  cop_gsp_code,
  cop_date,
  cop_fee_amt,
  cop_paid,
  cop_pol_batch_no,
  cop_prepared_by,
  cop_authorized,
  cop_authorized_by,
  cop_authorize_date,
  cop_cur_code,
  cop_quot_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cop_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_consultancy_pymts') }}
ORDER BY cop_code, valid_from
