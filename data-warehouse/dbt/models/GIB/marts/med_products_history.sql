-- source: stg_med_products  pk: pdct_id
SELECT
  pdct_id,
  pdct_typ_id_pdct_grp,
  pdct_typ_id_entry_mode,
  pdct_code,
  pdct_description,
  pdct_class_number,
  pdct_min_members,
  pdct_max_members,
  pdct_max_definable_limit,
  pdct_min_definable_limit,
  pdct_comm_rate,
  pdct_nhif_exempt,
  pdct_last_policy_no,
  pdct_std_pol_doc,
  pdct_open_cover,
  pdct_action_on_undefined_limit,
  pdct_claim_family_limit,
  pdct_pol_number_reset,
  pdct_prefix_mandatory,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdct_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_med_products') }}
ORDER BY pdct_id, valid_from
