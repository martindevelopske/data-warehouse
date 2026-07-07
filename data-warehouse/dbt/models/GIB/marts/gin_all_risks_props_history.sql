-- source: stg_gin_all_risks_props  pk: arp_code
SELECT
  arp_code,
  arp_prev_clms,
  arp_fam_property,
  arp_jeweler_name,
  arp_jeweler_add,
  arp_dt_last_exam,
  arp_photo_equip,
  arp_ipp_code,
  arp_ipu_code,
  arp_present_insurance,
  arp_present_amount,
  arp_qr_code,
  arp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY arp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_all_risks_props') }}
ORDER BY arp_code, valid_from
