-- source: stg_gin_xol_event_cessions  pk: xolevc_code
SELECT
  xolevc_code,
  xolevc_xols_code,
  xolevc_eve_code,
  xolevc_eve_sht_desc,
  xolevc_tran_date,
  xolevc_amount,
  xolevc_xas_code,
  xolevc_xol_code,
  xolevc_layer,
  xolevc_tocede,
  xolevc_excess,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolevc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_event_cessions') }}
ORDER BY xolevc_code, valid_from
