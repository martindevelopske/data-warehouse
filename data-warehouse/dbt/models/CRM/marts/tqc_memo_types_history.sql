-- source: stg_tqc_memo_types  pk: mtyp_code
SELECT
  mtyp_code,
  mtyp_sys_code,
  mtyp_memo_type,
  mtyp_appl_lvl,
  mtyp_status,
  mtyp_sub_code,
  mtyp_saa_code,
  mtyp_memo_seq_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtyp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_memo_types') }}
ORDER BY mtyp_code, valid_from
