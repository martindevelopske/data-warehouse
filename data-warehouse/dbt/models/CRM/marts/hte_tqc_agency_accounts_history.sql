-- source: stg_hte_tqc_agency_accounts  pk: rn_
SELECT
  rn_,
  aga_agn_code,
  aga_code,
  aga_date_created,
  aga_div_code,
  aga_modified_date,
  aga_wef,
  aga_wet,
  aga_created_by,
  aga_modified_by,
  aga_name,
  aga_remarks,
  aga_sht_desc,
  aga_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_agency_accounts') }}
ORDER BY rn_, valid_from
