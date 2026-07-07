-- source: stg_gin_invite_clients  pk: invite_cl_id
SELECT
  invite_cl_id,
  invite_cl_name,
  invite_cl_email,
  invite_date_created,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY invite_cl_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_invite_clients') }}
ORDER BY invite_cl_id, valid_from
