-- source: stg_gin_fire_props  pk: fire_code
SELECT
  fire_code,
  fire_ipu_code,
  fire_bldg_owner_occupier,
  fire_lighted,
  fire_prev_fire_prem,
  fire_bankrupt,
  fire_pol_assign,
  fire_stove_particulars,
  fire_manuf_process,
  fire_harzadous_goods,
  fire_bldg_details,
  fire_any_buss_details,
  fire_books_locked_dtls,
  fire_qr_code,
  fire_qsr_code,
  fire_location,
  fire_bldg_no_floors,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fire_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_props') }}
ORDER BY fire_code, valid_from
