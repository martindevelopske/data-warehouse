-- source: stg_gin_mach_profit_loss_props  pk: mpl_code
SELECT
  mpl_code,
  mpl_man_yr,
  mpl_indem_period,
  mpl_importance,
  mpl_spare_avail,
  mpl_ipp_code,
  mpl_ipu_code,
  mpl_works,
  mpl_fire_ins,
  mpl_conloss_ins,
  mpl_mach_ins,
  mpl_mach_pol_doc,
  mpl_prev_ins,
  mpl_prev_ins_co,
  mpl_auditor,
  mpl_firm_estab,
  mpl_works_exist,
  mpl_product_mthd,
  mpl_nof_interupt,
  mpl_interupt_dur,
  mpl_production_desc,
  mpl_repair_wrk,
  mpl_ext_repair_wrk,
  mpl_maintain,
  mpl_nof_emp,
  mpl_nof_maint_emp,
  mpl_fluctuation,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mach_profit_loss_props') }}
ORDER BY mpl_code, valid_from
