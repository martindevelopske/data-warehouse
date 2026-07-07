-- source: stg_gin_bndr_decl_excl_temp_sects  pk: bdets_code
SELECT
  bdets_code,
  bdets_bind_code,
  bdets_covt_code,
  bdets_sect_code,
  bdets_excl_tmp_col,
  bdets_scl_code,
  bdets_zero_limit_allowed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bdets_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bndr_decl_excl_temp_sects') }}
ORDER BY bdets_code, valid_from
