-- source: stg_temp_agency  pk: agn_sht_desc
SELECT
  agn_sht_desc,
  agn_account_manager,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agn_sht_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_agency') }}
ORDER BY agn_sht_desc, valid_from
