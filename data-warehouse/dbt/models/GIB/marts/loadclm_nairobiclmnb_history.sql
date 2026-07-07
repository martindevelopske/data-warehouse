-- source: stg_loadclm_nairobiclmnb  pk: gin_claimnumber
SELECT
  gin_claimnumber,
  gin_policynumber,
  gin_classcode,
  gin_accidentlossdate,
  gin_intimationdate,
  gin_totalclaimoutsta,
  gin_payments,
  gin_salvages,
  gin_recoveries,
  gin_mandatory,
  gin_ownshare,
  gin_quotashare,
  gin_1stsurplus,
  gin_2ndsurplus,
  gin_exolsurplus,
  gin_facultative,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gin_claimnumber ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_loadclm_nairobiclmnb') }}
ORDER BY gin_claimnumber, valid_from
