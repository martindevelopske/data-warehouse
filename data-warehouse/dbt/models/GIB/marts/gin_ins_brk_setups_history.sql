-- source: stg_gin_ins_brk_setups  pk: ins_code
SELECT
  ins_code,
  ins_brk_id,
  ins_ref_id,
  ins_ref_desc,
  ins_brk_ref_id,
  ins_brk_ref_desc,
  ins_ref_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ins_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ins_brk_setups') }}
ORDER BY ins_code, valid_from
