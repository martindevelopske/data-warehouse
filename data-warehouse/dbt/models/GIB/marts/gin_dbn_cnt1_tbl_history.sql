-- source: stg_gin_dbn_cnt1_tbl  pk: mtran_no
SELECT
  mtran_no,
  mtran_settlement,
  drtamnt,
  diff,
  cnt,
  tmap_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dbn_cnt1_tbl') }}
ORDER BY mtran_no, valid_from
