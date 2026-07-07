-- source: stg_tqc_subj_categories  pk: sca_code
SELECT
  sca_code,
  sca_desc,
  sca_name,
  sca_subj_area,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_subj_categories') }}
ORDER BY sca_code, valid_from
