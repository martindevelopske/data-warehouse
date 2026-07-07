-- source: stg_heritage_subcl_covt_sects  pk: heri
SELECT
  heri,
  scl_code,
  scl_desc,
  sclcovt_covt_code,
  sclcovt_covt_sht_desc,
  sect_code,
  sect_sht_desc,
  sect_desc,
  scl_coden,
  scl_descn,
  sclcovt_covt_coden,
  sclcovt_covt_sht_descn,
  new_sect,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY heri ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_heritage_subcl_covt_sects') }}
ORDER BY heri, valid_from
