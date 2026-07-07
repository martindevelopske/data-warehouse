-- source: stg_gin_ins_pymnt_audit  pk: ipa_id
SELECT
  ipa_id,
  ipa_mtran_no,
  ipa_other_mtran_no,
  ipa_comm_amnt,
  ipa_whtx_amnt,
  ipa_ins_pymnt,
  ipa_posted_by,
  ipa_cancld,
  ipa_cancld_by,
  ipa_client_code,
  ipa_post_date,
  ipa_canc_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ipa_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ins_pymnt_audit') }}
ORDER BY ipa_id, valid_from
