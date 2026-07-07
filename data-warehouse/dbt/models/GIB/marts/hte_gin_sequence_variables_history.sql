-- source: stg_hte_gin_sequence_variables  pk: rn_
SELECT
  rn_,
  sqv_code,
  sqv_key,
  sqv_processid,
  sqv_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_sequence_variables') }}
ORDER BY rn_, valid_from
