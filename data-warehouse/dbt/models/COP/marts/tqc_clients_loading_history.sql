-- source: stg_tqc_clients_loading  pk: clnt_code
SELECT
  clnt_code,
  clnt_insured,
  clnt_address1,
  clnt_address2,
  clnt_town,
  clnt_phone1,
  clnt_phone2,
  clnt_fax,
  clnt_email,
  clnt_gender,
  clnt_title,
  clnt_policy_number,
  clnt_agn_code,
  clnt_posted_by,
  clnt_posted_on,
  clnt_branch,
  clnt_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_clients_loading') }}
ORDER BY clnt_code, valid_from
