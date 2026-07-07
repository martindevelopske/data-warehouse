-- source: stg_gin_trans_authority_risks  pk: tar_id
SELECT
  tar_id,
  tar_ipu_code,
  tar_date,
  tar_date_posted,
  tar_post_status,
  tar_post_response,
  tar_created_by,
  tar_posted_by,
  tar_registration_no,
  tar_year_of_manufucture,
  tar_chassis_no,
  tar_engine_no,
  tar_make,
  tar_model,
  tar_insured_name,
  tar_insured_pin,
  tar_schedule_data_saved,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tar_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trans_authority_risks') }}
ORDER BY tar_id, valid_from
