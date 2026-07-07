-- source: stg_gin_web_orders  pk: ord_id
SELECT
  ord_id,
  ord_email,
  ord_amt,
  ord_curr,
  ord_date,
  ord_status,
  ord_type,
  ord_details,
  ord_em,
  ord_ipay_ref,
  ord_wct_code,
  ord_transrefno,
  ord_polno,
  ord_polname,
  ord_barcode,
  ord_agn_code,
  ord_clnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ord_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_orders') }}
ORDER BY ord_id, valid_from
