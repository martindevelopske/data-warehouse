-- source: stg_tqc_spr_contact_persons  pk: spr_cnt_code
SELECT
  spr_cnt_code,
  spr_code,
  spr_cnt_name,
  spr_cnt_title,
  spr_cnt_office_tel,
  spr_cnt_home_tel,
  spr_cnt_email,
  spr_cnt_wef_date,
  spr_cnt_wet_date,
  spr_cnt_twn_code,
  spr_cnt_physical_address,
  spr_cnt_description,
  spr_cnt_sts_code,
  spr_cnt_cou_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spr_cnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_spr_contact_persons') }}
ORDER BY spr_cnt_code, valid_from
