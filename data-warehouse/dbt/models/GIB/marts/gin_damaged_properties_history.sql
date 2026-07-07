-- source: stg_gin_damaged_properties  pk: dap_code
SELECT
  dap_code,
  dap_cmb_claim_no,
  dap_property_id,
  dap_item_desc,
  dap_purchase_dt,
  dap_cost_price,
  dap_dam_extent,
  dap_val_bfore_loss,
  dap_net_clm_amt,
  dap_where_purchased,
  dap_repair_cost,
  dap_wear_tear,
  dap_owner,
  dap_tpi_code,
  dap_interested_parties,
  dap_reg_clmt_code,
  dap_third_parties,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dap_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_damaged_properties') }}
ORDER BY dap_code, valid_from
