-- source: stg_tqc_transfers_items  pk: tti_code
SELECT
  tti_code,
  tti_tt_code,
  tti_item_code,
  tti_item_name,
  tti_item_sht_desc,
  tti_item_type,
  tti_trans_date,
  tti_trans_to,
  tti_trans_from,
  tti_done_by,
  tti_done_date,
  tti_authorized,
  tti_authorized_by,
  tti_authorized_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tti_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_transfers_items') }}
ORDER BY tti_code, valid_from
