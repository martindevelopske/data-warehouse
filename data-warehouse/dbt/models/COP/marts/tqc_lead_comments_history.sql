-- source: stg_tqc_lead_comments  pk: lcmnt_code
SELECT
  lcmnt_code,
  lcmnt_lds_code,
  lcmnt_usr_code,
  lcmnt_comment,
  lcmnt_date,
  lcmnt_usr_name,
  lcmnt_disposition,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lcmnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_lead_comments') }}
ORDER BY lcmnt_code, valid_from
