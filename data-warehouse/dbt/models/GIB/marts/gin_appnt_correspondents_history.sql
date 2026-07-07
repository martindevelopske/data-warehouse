-- source: stg_gin_appnt_correspondents  pk: apco_code
SELECT
  apco_code,
  apco_cor_code,
  apco_cmb_claim_no,
  apco_appnt_dt,
  apco_case_no,
  apco_authorised,
  apco_authorised_by,
  apco_authorised_dt,
  apco_per_code,
  apco_appointed_by_intermediary,
  apco_tpi_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY apco_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_appnt_correspondents') }}
ORDER BY apco_code, valid_from
