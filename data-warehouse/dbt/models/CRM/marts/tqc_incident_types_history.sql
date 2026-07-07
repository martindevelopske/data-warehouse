-- source: stg_tqc_incident_types  pk: inct_code
SELECT
  inct_code,
  inct_sht_desc,
  inct_desc,
  inct_owner,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY inct_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_incident_types') }}
ORDER BY inct_code, valid_from
