-- source: stg_tqc_sequences  pk: tseq_code
SELECT
  tseq_code,
  tseq_type,
  tseq_no_type,
  tseq_brn,
  tseq_uwyr,
  tseq_next_no,
  tseq_clnt_type,
  tseq_org_code,
  tseq_modified_by,
  tseq_modified_date,
  tseq_created_date,
  tseq_created_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tseq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sequences') }}
ORDER BY tseq_code, valid_from
