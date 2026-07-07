-- source: stg_tqc_org_subdiv_prev_heads  pk: osdph_code
SELECT
  osdph_code,
  osdph_osd_code,
  osdph_prev_agn_code,
  osdph_wet,
  osdph_osd_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY osdph_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_org_subdiv_prev_heads') }}
ORDER BY osdph_code, valid_from
