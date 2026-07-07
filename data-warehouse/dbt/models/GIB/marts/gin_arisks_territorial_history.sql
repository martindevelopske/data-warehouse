-- source: stg_gin_arisks_territorial  pk: ater_code
SELECT
  ater_code,
  ater_ipu_code,
  ater_territorial_limit,
  ater_excess_amt,
  ater_excess_minimum,
  ater_premises,
  ater_sum_insured,
  ater_qr_code,
  ater_qsr_code,
  ater_maintain_period,
  ater_comm_period,
  ater_test_period,
  ater_sub_contract,
  ater_nature_wrk,
  ater_main_contr,
  ater_principle,
  ater_title,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ater_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_arisks_territorial') }}
ORDER BY ater_code, valid_from
