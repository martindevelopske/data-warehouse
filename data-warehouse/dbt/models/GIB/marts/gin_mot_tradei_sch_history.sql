-- source: stg_gin_mot_tradei_sch  pk: mti_item_no
SELECT
  mti_item_no,
  mti_ipu_code,
  mti_own_dmg_per_vec,
  mti_own_dmg_per_eve,
  mti_bd_inj_per_vec,
  mti_bd_inj_per_eve,
  mti_prop_dmg_per_vec,
  mti_prop_dmg_per_eve,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mti_item_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mot_tradei_sch') }}
ORDER BY mti_item_no, valid_from
