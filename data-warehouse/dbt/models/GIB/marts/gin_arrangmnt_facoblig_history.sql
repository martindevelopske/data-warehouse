-- source: stg_gin_arrangmnt_facoblig  pk: afob_code
SELECT
  afob_code,
  afob_as_code,
  afob_comm_rate,
  afob_max_si_limit,
  afob_agn_code,
  afob_cession_rate,
  afob_prof_comm,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY afob_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_arrangmnt_facoblig') }}
ORDER BY afob_code, valid_from
