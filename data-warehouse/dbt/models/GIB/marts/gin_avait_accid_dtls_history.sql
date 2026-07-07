-- source: stg_gin_avait_accid_dtls  pk: aad_code
SELECT
  aad_code,
  aad_apd_code,
  aad_description,
  aad_tempdisable_total,
  aad_tempdisable_partial,
  aad_elimin_pr_partial,
  aad_elimin_pr_total,
  aad_max_benefit_partial,
  aad_max_benefit_total,
  aad_item_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aad_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_avait_accid_dtls') }}
ORDER BY aad_code, valid_from
