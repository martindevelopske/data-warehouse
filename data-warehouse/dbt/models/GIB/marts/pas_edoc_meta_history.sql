-- source: stg_pas_edoc_meta  pk: pemet_code
SELECT
  pemet_code,
  pemet_rnum,
  pemet_type,
  pemet_madatory,
  pemet_name,
  pemet_purpose,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pemet_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pas_edoc_meta') }}
ORDER BY pemet_code, valid_from
