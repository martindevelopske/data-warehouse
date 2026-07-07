-- source: stg_load_mick_claim_back  pk: claimno
SELECT
  claimno,
  polno,
  client,
  a_ipu_id,
  a_pro_sht_desc,
  dateofaccident,
  dateclaimnotified,
  peril,
  description,
  a_cur_symbol,
  osextodate,
  paidextodate,
  salvagetodate,
  recoveredtodate,
  facre,
  kenyare,
  retention,
  qst,
  fstsup,
  secsup,
  facreob,
  xol,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claimno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_mick_claim_back') }}
ORDER BY claimno, valid_from
