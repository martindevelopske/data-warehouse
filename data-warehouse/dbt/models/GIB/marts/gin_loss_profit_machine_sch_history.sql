-- source: stg_gin_loss_profit_machine_sch  pk: lopm_code
SELECT
  lopm_code,
  lopm_ipu_code,
  lopm_item_no,
  lopm_qty,
  lopm_desc,
  lopm_yr_manafucture,
  lopm_indemnity,
  lopm_importance,
  lopm_spares_replc_period,
  lopm_qr_code,
  lopm_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lopm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_loss_profit_machine_sch') }}
ORDER BY lopm_code, valid_from
