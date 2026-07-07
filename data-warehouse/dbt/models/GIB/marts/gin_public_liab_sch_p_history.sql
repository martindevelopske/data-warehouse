-- source: stg_gin_public_liab_sch_p  pk: plfp_code
SELECT
  plfp_code,
  plfp_item_no,
  plfp_item_desc,
  plfp_limit,
  plfp_premises,
  plfp_public,
  plfp_ipu_code,
  plfp_qr_code,
  plfp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY plfp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_public_liab_sch_p') }}
ORDER BY plfp_code, valid_from
