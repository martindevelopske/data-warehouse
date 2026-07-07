-- source: stg_tqc_towns  pk: twn_code
SELECT
  twn_code,
  twn_cou_code,
  twn_sht_desc,
  twn_name,
  twn_sts_code,
  twn_aims_code,
  twn_aims_dist_code,
  twn_fetched_from_aims,
  twn_dist_code,
  twn_created_by,
  twn_created_date,
  twn_modified_by,
  twn_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY twn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_towns') }}
ORDER BY twn_code, valid_from
