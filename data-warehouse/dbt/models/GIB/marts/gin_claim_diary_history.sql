-- source: stg_gin_claim_diary  pk: cd_cmb_claim_no
SELECT
  cd_cmb_claim_no,
  cd_item,
  cd_item_date,
  cd_tobedoneby_who,
  cd_exp_done_date,
  cd_actual_date,
  cd_done,
  cd_remarks,
  cd_user,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cd_cmb_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_diary') }}
ORDER BY cd_cmb_claim_no, valid_from
