-- source: stg_tqc_agency_directors  pk: adir_code
SELECT
  adir_code,
  adir_agn_code,
  adir_year,
  adir_name,
  adir_qualifications,
  adir_pct_holdg,
  adir_designation,
  adir_principle,
  adir_cou_code,
  adir_phone_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY adir_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_directors') }}
ORDER BY adir_code, valid_from
