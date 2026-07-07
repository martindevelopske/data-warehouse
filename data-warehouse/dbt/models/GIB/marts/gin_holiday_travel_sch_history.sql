-- source: stg_gin_holiday_travel_sch  pk: hts_code
SELECT
  hts_code,
  hts_ipu_code,
  hts_sections,
  hts_si,
  hts_prem,
  hts_qsr_code,
  hts_qr_code,
  hts_destination,
  hts_excess,
  hts_emb_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_holiday_travel_sch') }}
ORDER BY hts_code, valid_from
