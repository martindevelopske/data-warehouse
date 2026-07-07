-- source: stg_gin_det_prn  pk: det_code
SELECT
  det_code,
  det_sect_no,
  det_sect_head,
  det_prn_code,
  det_sec_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY det_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_det_prn') }}
ORDER BY det_code, valid_from
