-- source: stg_gin_survey_docs  pk: srvd_code
SELECT
  srvd_code,
  srvd_srv_code,
  srvd_doc_name,
  srvd_doc_path,
  srvd_pol_batch_no,
  srvd_ipu_code,
  srvd_prp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srvd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_survey_docs') }}
ORDER BY srvd_code, valid_from
