-- source: stg_lms_ord_ri_rcpt_instl  pk: orri_code
SELECT
  orri_code,
  orri_opri_code,
  orri_prts_code,
  orri_amount,
  orri_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY orri_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_lms_ord_ri_rcpt_instl') }}
ORDER BY orri_code, valid_from
