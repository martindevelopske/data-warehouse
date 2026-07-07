-- source: stg_xmlp_sched_output  pk: output_id
SELECT
  output_id,
  deleted,
  last_updated,
  created,
  document_data_available,
  document_data_compressed,
  document_data_content_type,
  document_data,
  xml_data_available,
  xml_data_compressed,
  xml_data_content_type,
  xml_data,
  message,
  status_detail,
  status,
  job_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY output_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_xmlp_sched_output') }}
ORDER BY output_id, valid_from
