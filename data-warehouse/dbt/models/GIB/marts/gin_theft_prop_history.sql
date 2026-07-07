-- source: stg_gin_theft_prop  pk: the_thieves_entered
SELECT
  the_thieves_entered,
  the_ipu_code,
  the_circum_date_loss,
  the_value_loss,
  the_recurence_precautions,
  the_record_kept,
  the_occupier,
  the_occup_after_buss,
  the_watch_man,
  the_precautions,
  the_burglar_alarm,
  the_manufacturer,
  the_date_installed,
  the_company_instal,
  the_locks,
  the_grd_floors,
  the_trap_doors,
  the_cellars,
  the_money_cover,
  the_alarm_type,
  the_contract,
  the_premises_desc,
  the_location,
  the_other_buildings,
  the_itemno,
  the_qr_code,
  the_qsr_code,
  the_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY the_thieves_entered ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_theft_prop') }}
ORDER BY the_thieves_entered, valid_from
