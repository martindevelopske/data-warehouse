-- source: stg_tqc_professional_regulatory_body  pk: prb_code
SELECT
  prb_code,
  prb_name,
  prb_description,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_professional_regulatory_body') }}
ORDER BY prb_code, valid_from
