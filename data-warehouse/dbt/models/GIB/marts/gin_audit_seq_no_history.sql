-- source: stg_gin_audit_seq_no  pk: asn_code
SELECT
  asn_code,
  asn_seq_code,
  asn_seq_type,
  asn_no_from,
  asn_no_to,
  asn_change_date,
  asn_change_by,
  asn_reason,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY asn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_audit_seq_no') }}
ORDER BY asn_code, valid_from
