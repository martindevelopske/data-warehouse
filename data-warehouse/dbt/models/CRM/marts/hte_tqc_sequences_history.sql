-- source: stg_hte_tqc_sequences  pk: rn_
SELECT
  rn_,
  created_date,
  modified_date,
  tseq_code,
  created_by,
  modified_by,
  tseq_brn,
  tseq_clnt_type,
  tseq_next_no,
  tseq_no_type,
  tseq_org_code,
  tseq_type,
  tseq_uwyr,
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
FROM {{ ref('stg_hte_tqc_sequences') }}
ORDER BY rn_, valid_from
