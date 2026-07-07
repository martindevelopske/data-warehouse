-- source: stg_gin_premier_selected_group  pk: ps_code
SELECT
  ps_code,
  ps_quot_code,
  ps_qr_code,
  ps_qp_code,
  ps_gpg_code,
  ps_gpg_name,
  ps_gpg_desc,
  ps_sect_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_premier_selected_group') }}
ORDER BY ps_code, valid_from
