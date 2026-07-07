-- source: stg_hte_tqc_mode_of_identity  pk: rn_
SELECT
  rn_,
  moi_code,
  moi_created_date,
  moi_modified_date,
  moi_org_code,
  moi_created_by,
  moi_format,
  moi_format_error,
  moi_modified_by,
  moi_name,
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
FROM {{ ref('stg_hte_tqc_mode_of_identity') }}
ORDER BY rn_, valid_from
