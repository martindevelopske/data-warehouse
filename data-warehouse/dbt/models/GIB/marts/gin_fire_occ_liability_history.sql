-- source: stg_gin_fire_occ_liability  pk: fir_occupier
SELECT
  fir_occupier,
  fir_liability_limit,
  fir_ipp_code,
  fir_ipu_code,
  fir_code,
  fir_desc,
  fir_itemno,
  fir_qr_code,
  fir_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fir_occupier ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_occ_liability') }}
ORDER BY fir_occupier, valid_from
