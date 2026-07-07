-- source: stg_gin_resc_srv_subcl  pk: rss_code
SELECT
  rss_code,
  rss_rs_code,
  rss_scl_code,
  rss_mandatory,
  rss_remarks,
  rss_done_date,
  rss_done_by,
  rss_scvts_code,
  rss_sect_code,
  rss_sect_type,
  rss_apply_as_discount,
  rss_charge,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rss_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_resc_srv_subcl') }}
ORDER BY rss_code, valid_from
