-- source: stg_tqc_client_attributes  pk: tca_code
SELECT
  tca_code,
  tca_attribute_name,
  tca_att_desc,
  tca_prompt,
  tca_att_range,
  tca_att_type_input,
  tca_col_name,
  tca_table_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tca_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_attributes') }}
ORDER BY tca_code, valid_from
