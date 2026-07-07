-- source: stg_hte_gin_audit_seq_no  pk: rn_
SELECT
  rn_,
  asn_code,
  asn_no_from,
  asn_no_to,
  asn_seq_code,
  asn_change_date,
  asn_change_by,
  asn_reason,
  asn_seq_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_audit_seq_no') }}
ORDER BY rn_, valid_from
