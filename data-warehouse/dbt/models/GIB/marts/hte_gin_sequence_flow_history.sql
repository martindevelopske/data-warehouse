-- source: stg_hte_gin_sequence_flow  pk: rn_
SELECT
  rn_,
  sqf_code,
  sqf_condition,
  sqf_processid,
  sqf_source,
  sqf_target,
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
FROM {{ ref('stg_hte_gin_sequence_flow') }}
ORDER BY rn_, valid_from
