-- source: stg_gin_sequences  pk: seq_code
SELECT
  seq_code,
  seq_type,
  seq_no_type,
  seq_brn,
  seq_uwyr,
  seq_next_no,
  seq_pro_prefix,
  seq_cou_code,
  seq_reg,
  seq_month,
  seq_date,
  sq_version,
  seq_organization_code,
  seq_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY seq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sequences') }}
ORDER BY seq_code, valid_from
