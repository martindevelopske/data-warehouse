-- source: stg_claim_data  pk: cl_ggt_trans_no
SELECT
  cl_ggt_trans_no,
  cl_create_date,
  cl_file_reference,
  cl_tran_ref_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cl_ggt_trans_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_claim_data') }}
ORDER BY cl_ggt_trans_no, valid_from
