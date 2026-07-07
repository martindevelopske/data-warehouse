-- source: stg_gin_channel_mix_budgets  pk: cmb_code
SELECT
  cmb_code,
  cmb_proposed_percentage,
  cmb_actual_percentage,
  cmb_act_code,
  cmb_gby_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_channel_mix_budgets') }}
ORDER BY cmb_code, valid_from
