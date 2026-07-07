-- source: stg_withtax_cleanup  pk: pr_pol_batch_no
SELECT
  pr_pol_batch_no,
  branch,
  pdt,
  trndate,
  trnno,
  tob,
  endno,
  agency,
  policy,
  bcom,
  grsprem,
  man,
  qst,
  fst,
  sst,
  fac,
  own,
  wht,
  acctype,
  accid,
  wthtxrate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pr_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_withtax_cleanup') }}
ORDER BY pr_pol_batch_no, valid_from
