-- source: stg_tqc_bank_territories  pk: bnkt_code
SELECT
  bnkt_code,
  bnkt_territory_name,
  bnkt_sht_desc,
  bnkt_bnk_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bnkt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_bank_territories') }}
ORDER BY bnkt_code, valid_from
