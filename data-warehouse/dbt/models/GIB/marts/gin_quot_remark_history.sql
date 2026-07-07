-- source: stg_gin_quot_remark  pk: qrmk_gr_code
SELECT
  qrmk_gr_code,
  qrmk_gr_sht_desc,
  qrmk_pro_code,
  qrmk_quot_code,
  qrmk_quot_no,
  qrmk_quot_revision_no,
  qrmk_qp_code,
  qrmk_remark,
  qrmk_gr_editable,
  qrmk_sbr_scl_code,
  qrmk_gr_heading,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qrmk_gr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_remark') }}
ORDER BY qrmk_gr_code, valid_from
