-- source: stg_gin_members  pk: mem_code
SELECT
  mem_code,
  mem_mem_code,
  mem_seq_no,
  mem_surname,
  mem_firstnames,
  mem_dob,
  mem_sex,
  mem_id_no,
  mem_doj,
  mem_dow,
  mem_blood_group,
  mem_typ_id_id_type,
  mem_staff_no,
  mem_dep_code,
  mem_cell_number,
  mem_marital_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mem_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_members') }}
ORDER BY mem_code, valid_from
