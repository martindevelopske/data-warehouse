-- source: stg_tqc_clients_tracking  pk: clntt_code
SELECT
  clntt_code,
  clntt_updated_fields,
  clntt_prev_values,
  clntt_updated_values,
  clntt_date_updated,
  clntt_updated_by,
  clntt_clnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clntt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_clients_tracking') }}
ORDER BY clntt_code, valid_from
