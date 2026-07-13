-- source: stg_hte_tqc_states  pk: rn_
SELECT
  rn_,
  sts_code,
  sts_cou_code,
  sts_created_date,
  sts_modified_date,
  sts_created_by,
  sts_modified_by,
  sts_name,
  sts_sht_desc,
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
FROM {{ ref('stg_hte_tqc_states') }}
ORDER BY rn_, valid_from
