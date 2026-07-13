-- source: stg_tqc_subj_sub_categories  pk: ssca_code
SELECT
  ssca_code,
  ssca_desc,
  ssca_name,
  ssca_value,
  ssca_sca_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ssca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_subj_sub_categories') }}
ORDER BY ssca_code, valid_from
