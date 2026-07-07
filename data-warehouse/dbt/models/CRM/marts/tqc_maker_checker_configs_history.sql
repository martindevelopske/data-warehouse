-- source: stg_tqc_maker_checker_configs  pk: mkc_code
SELECT
  mkc_code,
  mkc_sprc_code,
  mkc_sprca_code,
  mkc_sprsa_code,
  mkc_status,
  mkc_applicable_area,
  mkc_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mkc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_maker_checker_configs') }}
ORDER BY mkc_code, valid_from
