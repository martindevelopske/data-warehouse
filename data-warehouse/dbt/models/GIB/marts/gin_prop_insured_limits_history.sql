-- source: stg_gin_prop_insured_limits  pk: pril_code
SELECT
  pril_code,
  pril_ipp_code,
  pril_sect_code,
  pril_sect_sht_desc,
  pril_row_num,
  pril_calc_group,
  pril_limit_amt,
  pril_prem_rate,
  pril_prem_amt,
  pril_rate_type,
  pril_rate_desc,
  pril_sect_type,
  pril_sect_excess_detail,
  pril_original_prem_rate,
  pril_rate_change_remarks,
  pril_change_done_by,
  pril_min_premium,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pril_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prop_insured_limits') }}
ORDER BY pril_code, valid_from
