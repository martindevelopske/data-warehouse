-- source: stg_gin_quot_authorizations  pk: gqa_code
SELECT
  gqa_code,
  gqa_spsal_code,
  gqa_sprsa_code,
  gqa_level,
  gqa_tot_levels,
  gqa_authorized,
  gqa_authorized_date,
  gqa_authorized_usr_code,
  gqa_quot_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gqa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_authorizations') }}
ORDER BY gqa_code, valid_from
