-- source: stg_gin_trip_policy_sec2  pk: gtpsb_code
SELECT
  gtpsb_code,
  gtpsb_ipu_code,
  gtpsb_sgl_article_lmt,
  gtpsb_tot_limit,
  gtpsb_qr_code,
  gtpsb_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtpsb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trip_policy_sec2') }}
ORDER BY gtpsb_code, valid_from
