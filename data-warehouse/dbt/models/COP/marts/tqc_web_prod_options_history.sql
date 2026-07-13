-- source: stg_tqc_web_prod_options  pk: twpo_code
SELECT
  twpo_code,
  twpo_pop_code,
  twpo_desc,
  twpo_bind_code,
  twpo_twp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY twpo_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_prod_options') }}
ORDER BY twpo_code, valid_from
