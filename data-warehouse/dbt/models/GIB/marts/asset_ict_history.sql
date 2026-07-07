-- source: stg_asset_ict  pk: locate
SELECT
  locate,
  dept,
  user_eq,
  type_eq,
  mdel,
  cpusno,
  year,
  buyprice,
  delivery_date,
  supplier,
  asset_type,
  create_date,
  created_by,
  modify_date,
  modified_by,
  warranty_pd,
  warranty_wet,
  warranty_type,
  user_staff,
  staffno,
  destiny,
  dispol_value,
  dispol_year,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY locate ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_asset_ict') }}
ORDER BY locate, valid_from
