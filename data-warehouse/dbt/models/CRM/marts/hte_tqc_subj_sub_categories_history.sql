-- source: stg_hte_tqc_subj_sub_categories  pk: rn_
SELECT
  rn_,
  ssca_code,
  ssca_sca_code,
  ssca_desc,
  ssca_name,
  ssca_value,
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
FROM {{ ref('stg_hte_tqc_subj_sub_categories') }}
ORDER BY rn_, valid_from
