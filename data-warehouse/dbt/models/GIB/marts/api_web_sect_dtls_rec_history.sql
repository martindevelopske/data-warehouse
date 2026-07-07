-- source: stg_api_web_sect_dtls_rec  pk: pil_id
SELECT
  pil_id,
  pil_code,
  pil_web_ipu_code,
  pil_sect_code,
  pil_sect_sht_desc,
  pil_calc_group,
  pil_limit_amt,
  pil_prem_rate,
  pil_prem_amt,
  pil_rate_type,
  pil_sect_type,
  pil_min_premium,
  pil_comment,
  pil_multiplier_rate,
  pil_multiplier_div_factor,
  pil_annual_premium,
  pil_rate_div_fact,
  pil_compute,
  pil_dual_basis,
  pil_prem_accumulation,
  pil_declaration_section,
  pil_free_limit_amt,
  pil_limit_prd,
  pil_gis_ipu_code,
  pil_prorata_full,
  pil_row_num,
  pil_desc,
  pil_si_limit_type,
  pil_si_rate,
  pil_cover_type,
  pil_ipu_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pil_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_web_sect_dtls_rec') }}
ORDER BY pil_id, valid_from
