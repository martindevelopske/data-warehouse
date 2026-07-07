-- source: stg_gin_wrd_prn  pk: wrd_code
SELECT
  wrd_code,
  wrd_sect_head,
  wrd_sect_wording,
  wrd_det_code,
  wrd_sec_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_wrd_prn') }}
ORDER BY wrd_code, valid_from
