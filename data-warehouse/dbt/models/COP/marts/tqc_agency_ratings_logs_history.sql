-- source: stg_tqc_agency_ratings_logs  pk: arl_code
SELECT
  arl_code,
  arl_rorg_code,
  arl_ors_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY arl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_ratings_logs') }}
ORDER BY arl_code, valid_from
