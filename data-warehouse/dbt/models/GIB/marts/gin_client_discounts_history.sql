-- source: stg_gin_client_discounts  pk: cdisc_code
SELECT
  cdisc_code,
  cdisc_policy_applicable,
  cdisc_pol_policy_no,
  cdisc_wef,
  cdisc_wet,
  cdisc_disc_type,
  cdisc_disc_rate,
  cdisc_remarks,
  cdisc_date,
  cdisc_prepared_by,
  cdisc_agn_code,
  cdisc_authorised,
  cdisc_auth_by,
  cdisc_ref_no,
  cdisc_status,
  cdisc_cdisc_code,
  cdisc_cur_code,
  cdisc_brn_code,
  cdisc_act_code,
  cdisc_clnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cdisc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_client_discounts') }}
ORDER BY cdisc_code, valid_from
