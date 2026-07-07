-- source: stg_load_std  pk: year
SELECT
  year,
  period,
  trn_date,
  pdt,
  cls,
  gamt,
  gcom,
  extras,
  tlevy,
  man_amt,
  man_com,
  q_amt,
  q_com,
  f_amt,
  f_com,
  sp1_amt,
  sp1_com,
  sp2_amt,
  sp2_com,
  n_amt,
  a_pro_code,
  a_cur_rate,
  a_cur_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY year ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_std') }}
ORDER BY year, valid_from
