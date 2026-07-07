-- source: stg_tex_license_details  pk: ld_code
SELECT
  ld_code,
  ld_date_created,
  ld_wef,
  ld_wet,
  ld_license_number,
  agent_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ld_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_license_details') }}
ORDER BY ld_code, valid_from
