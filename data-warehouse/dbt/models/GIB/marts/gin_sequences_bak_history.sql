-- source: stg_gin_sequences_bak  pk: seqbk_code
SELECT
  seqbk_code,
  seqbk_type,
  seqbk_no_type,
  seqbk_brn,
  seqbk_uwyr,
  seqbk_next_no,
  seqbk_pro_prefix,
  seqbk_cou_code,
  seqbk_reg,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY seqbk_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sequences_bak') }}
ORDER BY seqbk_code, valid_from
