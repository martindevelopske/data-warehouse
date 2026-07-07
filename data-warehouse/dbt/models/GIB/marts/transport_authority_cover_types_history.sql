-- source: stg_transport_authority_cover_types  pk: tact_id
SELECT
  tact_id,
  tact_trans_authority,
  tact_covt_code,
  tact_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tact_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_transport_authority_cover_types') }}
ORDER BY tact_id, valid_from
