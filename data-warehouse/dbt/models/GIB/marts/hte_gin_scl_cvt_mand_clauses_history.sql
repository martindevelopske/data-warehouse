-- source: stg_hte_gin_scl_cvt_mand_clauses  pk: rn_
SELECT
  rn_,
  scvtmc_cls_code,
  scvtmc_code,
  scvtmc_scl_code,
  scvtmc_sclcovt_code,
  scvmtc_cls_mandatory,
  scvtmc_cls_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_scl_cvt_mand_clauses') }}
ORDER BY rn_, valid_from
