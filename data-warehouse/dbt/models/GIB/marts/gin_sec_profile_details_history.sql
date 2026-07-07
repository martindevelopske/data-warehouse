-- source: stg_gin_sec_profile_details  pk: sprofd_row_num
SELECT
  sprofd_row_num,
  sprofd_sprofm_code,
  sprofd_range_from,
  sprofd_range_to,
  sprofd_no_of_risks,
  sprofd_tot_si,
  sprofd_avg_si,
  sprofd_tot_prem,
  sprofd_avg_prem,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprofd_row_num ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sec_profile_details') }}
ORDER BY sprofd_row_num, valid_from
