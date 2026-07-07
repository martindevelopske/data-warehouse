-- source: stg_tqc_languages  pk: lang_code
SELECT
  lang_code,
  lang_sht_desc,
  lang_desc,
  lang_bundle,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lang_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_languages') }}
ORDER BY lang_code, valid_from
