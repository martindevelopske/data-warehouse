-- source: stg_tqc_eft_header  pk: eh_code
SELECT
  eh_code,
  eh_book_dt,
  eh_ref_no,
  eh_our_acnt,
  eh_desc,
  eh_sent_yn,
  eh_fm_dt,
  eh_to_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_eft_header') }}
ORDER BY eh_code, valid_from
