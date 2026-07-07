-- source: stg_tqc_payment_modes  pk: pmod_code
SELECT
  pmod_code,
  pmod_sht_desc,
  pmod_desc,
  pmod_naration,
  pmod_default,
  pmod_display_gis,
  pmod_created_by,
  pmod_created_date,
  pmod_modified_by,
  pmod_modified_date,
  pmod_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pmod_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_payment_modes') }}
ORDER BY pmod_code, valid_from
