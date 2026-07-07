-- source: stg_tex_insurer_agents  pk: ia_code
SELECT
  ia_code,
  ia_date_created,
  ia_end_date,
  ia_agent_id,
  ia_insurer_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ia_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_insurer_agents') }}
ORDER BY ia_code, valid_from
