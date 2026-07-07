-- source: stg_tqc_campaigns  pk: cmp_code
SELECT
  cmp_code,
  cmp_usr_code,
  cmp_date,
  cmp_sponsor,
  cmp_org_code,
  cmp_prod_code,
  cmp_sys_code,
  cmp_name,
  cmp_type,
  cmp_status,
  cmp_expt_close_date,
  cmp_tar_audiance,
  cmp_tar_size,
  cmp_num_sent,
  cmp_bgt_cost,
  cmp_actl_cost,
  cmp_expt_revenue,
  cmp_expt_sales_cnt,
  cmp_actl_sales_cnt,
  cmp_actl_response_cnt,
  cmp_expt_response_cnt,
  cmp_expt_roi,
  cmp_actl_roi,
  cmp_desc,
  cmp_objective,
  cmp_impression_cnt,
  cmp_cur_code,
  cmp_expt_cost,
  cmp_team_usr_code,
  cmp_event,
  cmp_venue,
  cmp_event_time,
  cmp_created_by,
  cmp_created_date,
  cmp_modified_by,
  cmp_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_campaigns') }}
ORDER BY cmp_code, valid_from
