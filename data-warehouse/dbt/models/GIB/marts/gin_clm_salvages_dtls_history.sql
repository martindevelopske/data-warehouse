-- source: stg_gin_clm_salvages_dtls  pk: csdt_code
SELECT
  csdt_code,
  csdt_cmb_claim_no,
  csdt_salvage_desc,
  csdt_location,
  csdt_min_bid,
  csdt_max_bid,
  csdt_sold,
  csdt_buyer,
  csdt_buying_price,
  csdt_sale_authorised,
  csdt_sale_trans_no,
  csdt_date,
  csdt_cbp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY csdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_salvages_dtls') }}
ORDER BY csdt_code, valid_from
