-- source: stg_gin_telematics_insured_stats  pk: tis_code
SELECT
  tis_code,
  tis_policy_no,
  tis_driving_time,
  tis_driving_distance,
  tis_max_speed,
  tis_no_of_exceptions,
  tis_score,
  tis_filter_begin,
  tis_filter_end,
  tis_min_score,
  tis_max_score,
  tis_retrieval_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tis_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_telematics_insured_stats') }}
ORDER BY tis_code, valid_from
