-- source: stg_cfc_heri_agts  pk: cfcagency
SELECT
  cfcagency,
  cfcagtname,
  heriagtcd,
  herisht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfcagency ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_heri_agts') }}
ORDER BY cfcagency, valid_from
