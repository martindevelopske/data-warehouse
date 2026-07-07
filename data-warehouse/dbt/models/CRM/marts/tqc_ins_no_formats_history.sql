-- source: stg_tqc_ins_no_formats  pk: inf_agn_code
SELECT
  inf_agn_code,
  inf_agn_polnoformat,
  inf_agn_polnoserial,
  inf_agn_polnosrlength,
  inf_agn_polfacrenoformat,
  inf_agn_polfacrenoserial,
  inf_agn_polfacresrlength,
  inf_agn_endosnoformat,
  inf_agn_endosserial,
  inf_agn_endossrlength,
  inf_agn_endosfacreformat,
  inf_agn_endosfacreserial,
  inf_agn_endosfacresrlength,
  inf_agn_marinenoformat,
  inf_agn_marineserial,
  inf_agn_marinesrlength,
  inf_agn_claimnoformat,
  inf_agn_claimserial,
  inf_agn_claimsrlength,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY inf_agn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_ins_no_formats') }}
ORDER BY inf_agn_code, valid_from
