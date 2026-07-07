-- source: stg_tqc_states  pk: sts_code
SELECT
  sts_code,
  sts_cou_code,
  sts_sht_desc,
  sts_name,
  sts_aims_code,
  sts_fetched_from_aims,
  sts_created_by,
  sts_created_date,
  sts_modified_by,
  sts_modified_date,
  twn_created_date,
  twn_created_by,
  twn_modified_date,
  twn_modified_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_states') }}
ORDER BY sts_code, valid_from
