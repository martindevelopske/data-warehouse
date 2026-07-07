-- source: stg_gin_peril_revisions20190111  pk: perrev_code
SELECT
  perrev_code,
  perrev_per_code,
  perrev_type,
  perrev_amount,
  perrev_ggt_trans_no,
  perrev_btr_trans_code,
  perrev_clmrev_code,
  perrev_coin_amnt,
  perrev_clmp_code,
  perrev_liab_admission,
  perrev_liab_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY perrev_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_peril_revisions20190111') }}
ORDER BY perrev_code, valid_from
