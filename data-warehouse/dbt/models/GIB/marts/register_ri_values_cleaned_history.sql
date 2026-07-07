-- source: stg_register_ri_values_cleaned  pk: prcode
SELECT
  prcode,
  policyno,
  endosno,
  polbatchno,
  currency,
  trantype,
  scl,
  trandate,
  risk,
  si,
  grossprem,
  grosscom,
  manprem,
  mancom,
  quotprem,
  quotcom,
  fstprem,
  fstcom,
  secprem,
  seccom,
  facrprem,
  facrcom,
  facrobprem,
  facrobcom,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_register_ri_values_cleaned') }}
ORDER BY prcode, valid_from
