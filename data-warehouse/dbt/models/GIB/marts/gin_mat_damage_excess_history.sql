-- source: stg_gin_mat_damage_excess  pk: mde_code
SELECT
  mde_code,
  mde_ipu_code,
  mde_item_no,
  mde_peril,
  mde_comm,
  mde_res,
  mde_qr_code,
  mde_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mde_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mat_damage_excess') }}
ORDER BY mde_code, valid_from
