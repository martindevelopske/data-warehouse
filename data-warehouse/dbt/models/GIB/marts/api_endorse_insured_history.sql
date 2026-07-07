-- source: stg_api_endorse_insured  pk: endi_id
SELECT
  endi_id,
  endi_session_id,
  endi_ipu_code,
  endi_client_code,
  endi_property_id,
  endi_item_desc,
  endi_wef,
  endi_wet,
  endi_binder_code,
  endi_covertype_code,
  endi_location,
  endi_town,
  endi_riskprem_amt,
  endi_add_edit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY endi_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_endorse_insured') }}
ORDER BY endi_id, valid_from
