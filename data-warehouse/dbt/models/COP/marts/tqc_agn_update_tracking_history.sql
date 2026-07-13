-- source: stg_tqc_agn_update_tracking  pk: aut_code
SELECT
  aut_code,
  aut_updated_by,
  aut_fields_updated,
  aut_date,
  aut_agn_code,
  aut_prev_data,
  aut_updated_data,
  aut_agn_code_bkp,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aut_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agn_update_tracking') }}
ORDER BY aut_code, valid_from
