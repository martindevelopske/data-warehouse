-- source: stg_bcm_contact_ref  pk: staffno
SELECT
  staffno,
  national_id,
  staffname,
  gis_usr_id,
  telno,
  alttelno,
  bcmrole,
  residence,
  staff_know_residence,
  bcm_function,
  update_date,
  updateby,
  exit_date,
  join_date,
  user_update,
  year_update,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY staffno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_bcm_contact_ref') }}
ORDER BY staffno, valid_from
