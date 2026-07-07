-- source: stg_tex_incoming_requests  pk: ic_id
SELECT
  ic_id,
  ic_request_number,
  ic_request_type,
  ic_relationship_id,
  ic_request_date,
  ic_succeeded,
  ic_request_body,
  ic_response_body,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ic_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_incoming_requests') }}
ORDER BY ic_id, valid_from
