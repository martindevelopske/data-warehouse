-- source: stg_gin_med_members_sch  pk: med_code
SELECT
  med_code,
  med_ipu_code,
  med_mem_code,
  med_status,
  med_loading_factor,
  med_excess_amt,
  med_excess_type,
  med_wef,
  med_wet,
  med_created_by,
  med_card_issued,
  med_card_issue_date,
  med_in_card_listing,
  med_med_code,
  med_tran_status,
  med_nhif_exempt,
  med_pol_batch_no,
  med_loading_remarks,
  med_category,
  med_med_wef,
  med_med_wet,
  med_member_type,
  med_limit,
  med_age,
  med_mem_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY med_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_med_members_sch') }}
ORDER BY med_code, valid_from
