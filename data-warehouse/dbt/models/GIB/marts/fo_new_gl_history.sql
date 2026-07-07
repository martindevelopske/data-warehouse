-- source: stg_fo_new_gl  pk: fng_agnt_sht_desc
SELECT
  fng_agnt_sht_desc,
  fng_agnt_name,
  fng_agnt_acc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fng_agnt_sht_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fo_new_gl') }}
ORDER BY fng_agnt_sht_desc, valid_from
