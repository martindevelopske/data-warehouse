-- source: stg_gin_books_sch  pk: bsc_code
SELECT
  bsc_code,
  bsc_ipu_code,
  bsc_item_no,
  bsc_sht_desc,
  bsc_desc,
  bsc_si_amt,
  bsc_qr_code,
  bsc_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bsc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_books_sch') }}
ORDER BY bsc_code, valid_from
