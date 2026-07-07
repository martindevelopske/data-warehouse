-- source: GIB.tq_gis.gin_golfers_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gol_code')  AS gol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_phy_inf_defect') AS gol_phy_inf_defect,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_good_health') AS gol_good_health,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_accidents_loss') AS gol_accidents_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gol_caddy_inj') AS gol_caddy_inj,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gol_ipp_code') AS gol_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gol_ipu_code') AS gol_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_pers_acc') AS gol_pers_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_equip_loss') AS gol_equip_loss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_loss_pers_effects') AS gol_loss_pers_effects,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_third_party_claim') AS gol_third_party_claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_any_decline') AS gol_any_decline,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gol_dtls_insurance') AS gol_dtls_insurance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gol_qr_code') AS gol_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gol_qsr_code') AS gol_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_golfers_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
