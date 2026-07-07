-- source: stg_gin_sections_sub_perils  pk: ssp_code
SELECT
  ssp_code,
  ssp_sht_desc,
  ssp_desc,
  ssp_sect_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ssp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sections_sub_perils') }}
ORDER BY ssp_code, valid_from
