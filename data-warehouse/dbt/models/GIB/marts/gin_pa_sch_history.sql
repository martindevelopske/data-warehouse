-- source: stg_gin_pa_sch  pk: pas_code
SELECT
  pas_code,
  pas_ipu_code,
  pas_benefit,
  pas_event,
  pas_amt,
  pas_item_no,
  pas_qr_code,
  pas_qsr_code,
  pas_coverage,
  pas_liability_limit,
  pas_premium,
  pas_pa_ttd,
  pas_pa_perm,
  pas_pa_med,
  pas_ben_relation,
  pas_email,
  pas_passport_no,
  pas_telephone_no,
  pas_paben_code,
  pas_id_no,
  pas_dob,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pas_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pa_sch') }}
ORDER BY pas_code, valid_from
