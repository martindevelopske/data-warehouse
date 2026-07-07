-- source: stg_gin_fire_own_liability  pk: fol_owner
SELECT
  fol_owner,
  fol_liability_limit,
  fol_ipp_code,
  fol_ipu_code,
  fol_code,
  fol_desc,
  fol_itemno,
  fol_qr_code,
  fol_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fol_owner ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_own_liability') }}
ORDER BY fol_owner, valid_from
