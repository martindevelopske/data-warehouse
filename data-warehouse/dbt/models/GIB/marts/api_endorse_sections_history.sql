-- source: stg_api_endorse_sections  pk: endsec_code
SELECT
  endsec_code,
  endsec_endi_id,
  endsec_pil_code,
  endsec_limit_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY endsec_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_endorse_sections') }}
ORDER BY endsec_code, valid_from
