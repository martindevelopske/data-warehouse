-- source: stg_toad_plan_table  pk: statement_id
SELECT
  statement_id,
  plan_id,
  timestamp,
  remarks,
  operation,
  options,
  object_node,
  object_owner,
  object_name,
  object_alias,
  object_instance,
  object_type,
  optimizer,
  search_columns,
  id,
  parent_id,
  depth,
  position,
  cost,
  cardinality,
  bytes,
  other_tag,
  partition_start,
  partition_stop,
  partition_id,
  other,
  distribution,
  cpu_cost,
  io_cost,
  temp_space,
  access_predicates,
  filter_predicates,
  projection,
  time,
  qblock_name,
  other_xml,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY statement_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_toad_plan_table') }}
ORDER BY statement_id, valid_from
