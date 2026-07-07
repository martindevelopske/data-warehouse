-- source: stg_tqc_agency_accounts  pk: aga_code
SELECT
  aga_code,
  aga_sht_desc,
  aga_name,
  aga_agn_code,
  aga_created_by,
  aga_date_created,
  aga_status,
  aga_remarks,
  aga_wef,
  aga_wet,
  aga_div_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aga_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_accounts') }}
ORDER BY aga_code, valid_from
