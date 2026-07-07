-- source: stg_gin_sports_sections_sch  pk: ssc_code
SELECT
  ssc_code,
  ssc_ipu_code,
  ssc_item,
  ssc_item_desc,
  ssc_amt,
  ssc_itemno,
  ssc_qr_code,
  ssc_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ssc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sports_sections_sch') }}
ORDER BY ssc_code, valid_from
