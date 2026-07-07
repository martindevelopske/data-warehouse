-- source: stg_tqc_sys_reserved_words  pk: tsrw_code
SELECT
  tsrw_code,
  tsrw_sys_code,
  tsrw_tsrc_code,
  tsrw_type,
  tsrw_editable,
  tsrw_name,
  tsrw_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsrw_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_reserved_words') }}
ORDER BY tsrw_code, valid_from
