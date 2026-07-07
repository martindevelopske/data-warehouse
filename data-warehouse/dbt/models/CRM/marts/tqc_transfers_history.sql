-- source: stg_tqc_transfers  pk: tt_code
SELECT
  tt_code,
  tt_trans_type,
  tt_trans_date,
  tt_trans_to_code,
  tt_trans_to_name,
  tt_trans_from_code,
  tt_trans_from_name,
  tt_done_by,
  tt_done_date,
  tt_authorized,
  tt_authorized_by,
  tt_authorized_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_transfers') }}
ORDER BY tt_code, valid_from
