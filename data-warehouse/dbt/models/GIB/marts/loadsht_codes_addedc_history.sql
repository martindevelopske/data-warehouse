-- source: stg_loadsht_codes_addedc  pk: clnt_old_policy_no
SELECT
  clnt_old_policy_no,
  clnt_new_policy_no,
  clnt_old_clnt_sht_de,
  clnt_new_clnt_sht_de,
  clnt_name_of_insured,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnt_old_policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_loadsht_codes_addedc') }}
ORDER BY clnt_old_policy_no, valid_from
