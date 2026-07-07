-- source: stg_gin_quotation_slips  pk: quos_code
SELECT
  quos_code,
  quos_no,
  quos_brn_code,
  quos_date,
  quos_status,
  quos_prepared_by,
  quos_prepared_dt,
  quos_source,
  quos_div_code,
  quos_authorised_by,
  quos_authorised_dt,
  quos_prp_code,
  quos_cur_symbol,
  quos_cur_code,
  quos_agnt_agent_code,
  quos_quo_code,
  quos_clnt_type,
  quos_prs_code,
  quos_mktr_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY quos_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_slips') }}
ORDER BY quos_code, valid_from
