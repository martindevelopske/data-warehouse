-- source: stg_cfc_m_pols_b4_olas  pk: ggtdate
SELECT
  ggtdate,
  tob,
  pdt,
  freq,
  policyno,
  cfcno,
  cfcagtno,
  pyty,
  cltcode,
  dueinst,
  pdinst,
  nextdue,
  anv,
  uwyr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ggtdate ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_m_pols_b4_olas') }}
ORDER BY ggtdate, valid_from
