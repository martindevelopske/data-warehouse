-- source: stg_pas_edoc_main  pk: pem_name
SELECT
  pem_name,
  pem_par_type,
  pem_funcnal,
  pem_code,
  pem_num,
  pem_pemet_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pem_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pas_edoc_main') }}
ORDER BY pem_name, valid_from
