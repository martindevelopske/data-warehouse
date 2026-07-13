-- source: stg_tqc_mob_pymnt_types_prefixes  pk: mptp_code
SELECT
  mptp_code,
  mptp_mob_no_prefix,
  mptp_mpt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mptp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_mob_pymnt_types_prefixes') }}
ORDER BY mptp_code, valid_from
