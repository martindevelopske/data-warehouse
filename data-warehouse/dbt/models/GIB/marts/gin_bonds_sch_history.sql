-- source: stg_gin_bonds_sch  pk: bs_code
SELECT
  bs_code,
  bs_subject,
  bs_wordings,
  bs_ipu_code,
  bs_pol_batch_no,
  bs_template,
  bs_qr_code,
  bs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bonds_sch') }}
ORDER BY bs_code, valid_from
