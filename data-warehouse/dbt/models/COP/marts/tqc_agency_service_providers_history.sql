-- source: stg_tqc_agency_service_providers  pk: agnt_code
SELECT
  agnt_code,
  agnt_spr_code,
  agnt_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_service_providers') }}
ORDER BY agnt_code, valid_from
