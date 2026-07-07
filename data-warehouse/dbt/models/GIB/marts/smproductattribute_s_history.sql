-- source: stg_smproductattribute_s  pk: namedobject_id_sequenceid_
SELECT
  namedobject_id_sequenceid_,
  namedobject_id_objecttype_,
  productattribute_productname_,
  productattribute_itfclabel_,
  productattribute_version_,
  productattribute_os_,
  productattribute_productsize_,
  productattribute_prdpath_,
  productattribute_parent_,
  productattribute_visible_,
  productattribute_open_,
  productattribute_descr_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY namedobject_id_sequenceid_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smproductattribute_s') }}
ORDER BY namedobject_id_sequenceid_, valid_from
