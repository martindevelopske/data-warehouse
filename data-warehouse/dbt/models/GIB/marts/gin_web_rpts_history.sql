-- source: stg_gin_web_rpts  pk: prpt_code
SELECT
  prpt_code,
  prpt_prpty_code,
  prpt_bind_code,
  prpt_sect_code,
  prpt_script_type,
  prpt_output_type,
  prpt_template_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_rpts') }}
ORDER BY prpt_code, valid_from
