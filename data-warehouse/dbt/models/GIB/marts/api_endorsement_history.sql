-- source: stg_api_endorsement  pk: end_session_id
SELECT
  end_session_id,
  end_transtype,
  end_wef,
  end_wet,
  end_remarks,
  end_isreginal,
  end_batch_no,
  end_new_batch_no,
  end_prp_code,
  end_intro_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY end_session_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_endorsement') }}
ORDER BY end_session_id, valid_from
