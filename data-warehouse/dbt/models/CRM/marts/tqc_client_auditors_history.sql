-- source: stg_tqc_client_auditors  pk: clntaud_code
SELECT
  clntaud_code,
  clntaud_clnt_code,
  clntaud_year,
  clntaud_name,
  clntaud_qualifications,
  clntaud_telephone,
  clntaud_designation,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clntaud_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_auditors') }}
ORDER BY clntaud_code, valid_from
