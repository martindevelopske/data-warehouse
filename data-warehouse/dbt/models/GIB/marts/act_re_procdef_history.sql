-- source: stg_act_re_procdef  pk: id_
SELECT
  id_,
  rev_,
  category_,
  name_,
  key_,
  version_,
  deployment_id_,
  resource_name_,
  dgrm_resource_name_,
  has_start_form_key_,
  suspension_state_,
  tenant_id_,
  version_tag_,
  history_ttl_,
  startable_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_act_re_procdef') }}
ORDER BY id_, valid_from
