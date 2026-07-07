-- source: stg_do_mapping_agency  pk: codeye
SELECT
  codeye,
  bbf_code,
  bbf_agency_code,
  bbf_agnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY codeye ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_do_mapping_agency') }}
ORDER BY codeye, valid_from
