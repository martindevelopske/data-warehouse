-- source: stg_tex_ren_policies_documents  pk: renewal_pol_batch_no
SELECT
  renewal_pol_batch_no,
  documents_doc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY renewal_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_ren_policies_documents') }}
ORDER BY renewal_pol_batch_no, valid_from
