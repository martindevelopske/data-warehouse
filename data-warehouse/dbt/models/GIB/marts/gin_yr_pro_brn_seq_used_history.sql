-- source: stg_gin_yr_pro_brn_seq_used  pk: ypbu_code
SELECT
  ypbu_code,
  ypbu_ypb_code,
  ypbu_acc_code,
  ypbu_serial,
  ypbu_brn_code,
  ypbu_pol_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ypbu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_yr_pro_brn_seq_used') }}
ORDER BY ypbu_code, valid_from
