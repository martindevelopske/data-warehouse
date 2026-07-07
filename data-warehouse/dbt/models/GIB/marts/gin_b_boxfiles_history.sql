-- source: stg_gin_b_boxfiles  pk: bbf_code
SELECT
  bbf_code,
  bbf_agency_code,
  bbf_agency,
  bbf_pdt_code,
  bbf_year,
  bbf_usedno,
  bbf_done_date,
  bbf_done_by,
  bbf_remarks,
  bbf_file_code,
  bbf_agnt_code,
  bbf_pro_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bbf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_b_boxfiles') }}
ORDER BY bbf_code, valid_from
