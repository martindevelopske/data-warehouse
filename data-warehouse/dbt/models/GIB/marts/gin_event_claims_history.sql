-- source: stg_gin_event_claims  pk: evnt_clm_code
SELECT
  evnt_clm_code,
  evnt_clm_cmb_claim_no,
  evnt_clm_eve_code,
  evnt_clm_authorized,
  evnt_clm_authorized_by,
  evnt_clm_authorized_date,
  evnt_clm_action,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY evnt_clm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_event_claims') }}
ORDER BY evnt_clm_code, valid_from
