-- source: stg_tqc_rating_organizations  pk: rorg_code
SELECT
  rorg_code,
  rorg_desc,
  rorg_sht_desc,
  rorg_contract_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rorg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_rating_organizations') }}
ORDER BY rorg_code, valid_from
