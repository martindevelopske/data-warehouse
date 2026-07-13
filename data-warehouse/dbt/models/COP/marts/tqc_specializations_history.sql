-- source: stg_tqc_specializations  pk: spz_code
SELECT
  spz_code,
  spz_sht_desc,
  spz_name,
  spz_occ_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spz_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_specializations') }}
ORDER BY spz_code, valid_from
