-- source: stg_tqc_activity_notes  pk: ant_code
SELECT
  ant_code,
  ant_acc_code,
  ant_contact_code,
  ant_subject,
  ant_notes,
  ant_attachment,
  ant_act_code,
  ant_attachment_type,
  ant_file_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ant_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_activity_notes') }}
ORDER BY ant_code, valid_from
