-- source: stg_tqc_divisions  pk: div_code
SELECT
  div_code,
  div_name,
  div_sht_desc,
  div_division_status,
  div_org_code,
  div_order,
  div_asst_director,
  div_director,
  div_contact_email,
  div_contact_no,
  div_created_by,
  div_created_date,
  div_modified_by,
  div_modified_date,
  div_default,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY div_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_divisions') }}
ORDER BY div_code, valid_from
