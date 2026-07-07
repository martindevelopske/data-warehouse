-- source: stg_gin_web_travel_parties  pk: wtrvlp_gs_code
SELECT
  wtrvlp_gs_code,
  wtrvlp_wtar_name,
  wtrvlp_min_no_of_travellers,
  wtrvlp_max_no_of_travellers,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wtrvlp_gs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_travel_parties') }}
ORDER BY wtrvlp_gs_code, valid_from
