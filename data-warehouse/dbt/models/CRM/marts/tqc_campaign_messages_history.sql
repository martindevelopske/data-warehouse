-- source: stg_tqc_campaign_messages  pk: cmsg_code
SELECT
  cmsg_code,
  cmsg_type,
  cmsg_cmp_code,
  cmsg_subj,
  cmsg_body,
  cmsg_status,
  cmsg_date,
  cmsg_send_all,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmsg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_campaign_messages') }}
ORDER BY cmsg_code, valid_from
