-- source: stg_tex_towns  pk: twn_code
SELECT
  twn_code,
  twn_name,
  twn_sht_desc,
  twn_cou_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY twn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_towns') }}
ORDER BY twn_code, valid_from
