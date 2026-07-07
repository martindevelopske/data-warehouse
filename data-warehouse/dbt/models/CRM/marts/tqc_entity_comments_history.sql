-- source: stg_tqc_entity_comments  pk: ecmt_code
SELECT
  ecmt_code,
  ecmt_comment,
  ecmt_disposition,
  ecmt_user_code,
  ecmt_account_code,
  ecmt_created_by,
  ecmt_created_date,
  ecmt_modified_by,
  ecmt_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ecmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_entity_comments') }}
ORDER BY ecmt_code, valid_from
