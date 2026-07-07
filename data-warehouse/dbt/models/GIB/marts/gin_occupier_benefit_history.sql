-- source: stg_gin_occupier_benefit  pk: ocb_code
SELECT
  ocb_code,
  ocb_ipu_code,
  ocb_qr_code,
  ocb_ben_desc,
  ocb_limit,
  ocb_item_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ocb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_occupier_benefit') }}
ORDER BY ocb_code, valid_from
