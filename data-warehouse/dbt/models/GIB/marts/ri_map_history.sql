-- source: stg_ri_map  pk: new_id
SELECT
  new_id,
  arrangement,
  trt_type,
  treaty_id,
  treaty_name,
  a_trs_sht_desc,
  a_trs_code,
  a_ta_sht_desc,
  a_ta_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY new_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ri_map') }}
ORDER BY new_id, valid_from
