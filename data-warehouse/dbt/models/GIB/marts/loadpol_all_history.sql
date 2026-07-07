-- source: stg_loadpol_all  pk: gin_policynumber
SELECT
  gin_policynumber,
  gin_classcode,
  gin_subcode,
  gin_coverdatefrom,
  gin_coverdateto,
  gin_inceptiondate,
  gin_initialdateto,
  gin_clientcode,
  gin_agentcode,
  gin_policystatus,
  gin_policyrenewable,
  gin_initialsuminsure,
  gin_suminsured,
  gin_tygrosspremium,
  gin_lygrosspremium,
  gin_traininglevy,
  gin_phcfund,
  gin_stampduty,
  gin_netpremium,
  gin_futureannualprem,
  gin_facultativepolic,
  gin_postedby,
  gin_postedon,
  gin_branch,
  a_pol_agnt_agent_code,
  a_agnt_sht_desc,
  load,
  load_remarks,
  a_pol_brn_code,
  a_pol_brn_sht_desc,
  a_pol_pro_code,
  a_pro_sht_desc,
  a_pol_prp_code,
  a_pol_prp_sht_desc,
  uwcalc,
  poltype,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gin_policynumber ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_loadpol_all') }}
ORDER BY gin_policynumber, valid_from
