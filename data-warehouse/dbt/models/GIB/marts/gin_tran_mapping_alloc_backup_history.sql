-- source: stg_gin_tran_mapping_alloc_backup  pk: tmap_mtran_no
SELECT
  tmap_mtran_no,
  tmap_mtran_ref_no,
  tmap_check_mtran_no,
  tmap_amount,
  tmap_drcr,
  tmap_check_mtran_ref_no,
  tmap_posting_date,
  tmap_posted_by,
  tmap_status,
  tmap_code,
  tmap_amount_b4_cleaning,
  tmap_cleaned,
  tmap_undo_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tmap_mtran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_tran_mapping_alloc_backup') }}
ORDER BY tmap_mtran_no, valid_from
