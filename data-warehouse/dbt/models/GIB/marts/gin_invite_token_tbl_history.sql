-- source: stg_gin_invite_token_tbl  pk: invite_tk_id
SELECT
  invite_tk_id,
  invite_tk_key,
  invite_tk_email,
  invite_tk_orderid,
  invite_tk_invs,
  invite_tk_tstamp,
  invite_tk_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY invite_tk_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_invite_token_tbl') }}
ORDER BY invite_tk_id, valid_from
