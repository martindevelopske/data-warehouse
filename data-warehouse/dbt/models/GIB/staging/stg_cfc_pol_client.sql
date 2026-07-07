-- source: GIB.tq_gis.cfc_pol_client  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prp_code')  AS prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'surname')  AS surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'othernames') AS othernames,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_sht_desc') AS prp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pobox')    AS pobox,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_postal_code') AS prp_postal_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_postal_name') AS prp_postal_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_town') AS prp_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_country') AS prp_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inceptdt') AS inceptdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'renewdt')  AS renewdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paytyp')   AS paytyp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'si')        AS si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'totprem')   AS totprem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paidto')   AS paidto,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premium')   AS premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telno')    AS telno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heripdt')  AS heripdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heripolicy') AS heripolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heriagent') AS heriagent,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'heripdtcd') AS heripdtcd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'heriprp_code') AS heriprp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'heribatch_no') AS heribatch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heriendosno') AS heriendosno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'heripolinno') AS heripolinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_pol_client'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
