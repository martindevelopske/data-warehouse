-- source: stg_aki_clm_police_tb  pk: investigator
SELECT
  investigator,
  investigator_no,
  police_addr,
  ob_number,
  ob_date,
  intended_prosecution,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY investigator ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_clm_police_tb') }}
ORDER BY investigator, valid_from
