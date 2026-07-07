-- source: stg_gin_yr_pro_brn_seq  pk: ypb_pro_code
SELECT
  ypb_pro_code,
  ypb_brn_code,
  ypb_uwyr,
  ypb_code,
  ypb_acc_code,
  ypb_seq_from,
  ypb_seq_to,
  ypb_last_pol_seq,
  ypb_seq_grant_date,
  ypb_seq_set_user,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ypb_pro_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_yr_pro_brn_seq') }}
ORDER BY ypb_pro_code, valid_from
