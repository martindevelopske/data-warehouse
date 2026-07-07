-- source: stg_gin_scl_cvt_mand_clauses  pk: scvtmc_code
SELECT
  scvtmc_code,
  scvtmc_cls_code,
  scvtmc_sclcovt_code,
  scvtmc_scl_code,
  scvtmc_cls_sht_desc,
  scvmtc_cls_mandatory,
  scvtmc_web_ordering,
  scvtmc_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scvtmc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_scl_cvt_mand_clauses') }}
ORDER BY scvtmc_code, valid_from
