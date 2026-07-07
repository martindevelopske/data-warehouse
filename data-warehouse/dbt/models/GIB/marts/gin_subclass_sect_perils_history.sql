-- source: stg_gin_subclass_sect_perils  pk: ssp_code
SELECT
  ssp_code,
  ssp_per_code,
  ssp_per_sht_desc,
  ssp_scl_code,
  ssp_sect_code,
  ssp_sect_sht_desc,
  ssp_peril_type,
  ssp_limit_type,
  ssp_peril_limit,
  ssp_expire_on_claim,
  ssp_limit_multiplier,
  ssp_limit_description,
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
FROM {{ ref('stg_gin_subclass_sect_perils') }}
ORDER BY ssp_code, valid_from
