-- source: stg_gin_endorsement_dets  pk: end_code
SELECT
  end_code,
  end_sht_desc,
  end_details,
  end_rmk_level,
  end_trans_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY end_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_endorsement_dets') }}
ORDER BY end_code, valid_from
