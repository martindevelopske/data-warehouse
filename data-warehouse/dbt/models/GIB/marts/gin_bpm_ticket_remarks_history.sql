-- source: stg_gin_bpm_ticket_remarks  pk: tcktr_code
SELECT
  tcktr_code,
  tcktr_remarks,
  tcktr_by,
  tcktr_date,
  tcktr_tckt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tcktr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bpm_ticket_remarks') }}
ORDER BY tcktr_code, valid_from
