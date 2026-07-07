-- source: stg_gis_debtors  pk: gismonth
SELECT
  gismonth,
  gisacc,
  gisrefno,
  transdate,
  gispolicyno,
  gisprem,
  giscomm,
  giswhtx,
  gissd,
  gistl,
  gisphfund,
  gisextras,
  gisnetamt,
  gisdrcrno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gismonth ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gis_debtors') }}
ORDER BY gismonth, valid_from
