-- source: stg_gin_max_tender_business  pk: mtb_code
SELECT
  mtb_code,
  mtb_percentage,
  mtb_amount,
  mtb_brn_code,
  mtb_gby_code,
  mtb_tran_type,
  mtb_qsc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_max_tender_business') }}
ORDER BY mtb_code, valid_from
