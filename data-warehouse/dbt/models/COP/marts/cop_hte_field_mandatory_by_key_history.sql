-- source: stg_hte_field_mandatory_by_key  pk: rn_
SELECT
  rn_,
  fmbk_field_id,
  fmbk_id,
  fmbk_key_identifier,
  fmbk_filter_key,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_hte_field_mandatory_by_key') }}
ORDER BY rn_, valid_from
