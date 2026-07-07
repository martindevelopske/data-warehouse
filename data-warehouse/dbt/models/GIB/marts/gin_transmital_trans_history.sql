-- source: stg_gin_transmital_trans  pk: tt_code
SELECT
  tt_code,
  tt_gui_id,
  tt_pol_batch_no,
  tt_amount,
  tt_gen_date,
  tt_gen_by,
  tt_posted,
  tt_authorised,
  tt_auth_by,
  tt_auth_date,
  tt_mtran_no,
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
FROM {{ ref('stg_gin_transmital_trans') }}
ORDER BY tt_code, valid_from
