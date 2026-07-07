-- source: stg_tqc_group_clnt_dtls  pk: grpd_code
SELECT
  grpd_code,
  grpd_clnt_code,
  grpd_grp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grpd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_group_clnt_dtls') }}
ORDER BY grpd_code, valid_from
