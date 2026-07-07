-- source: stg_gin_contents  pk: con_code
SELECT
  con_code,
  con_item_no,
  con_desc,
  con_value,
  con_ipp_code,
  con_ipu_code,
  con_ren_ipu_code,
  con_constructed_of,
  con_type,
  con_qr_code,
  con_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY con_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_contents') }}
ORDER BY con_code, valid_from
