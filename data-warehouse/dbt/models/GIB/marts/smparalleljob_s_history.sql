-- source: stg_smparalleljob_s  pk: namedobject_id_sequenceid_
SELECT
  namedobject_id_sequenceid_,
  namedobject_id_objecttype_,
  paralleljob_isselfdeleting_,
  paralleljob_lastsavetime_,
  paralleljob_state_,
  paralleljob_finishstate_,
  paralleljob_oemjobid_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY namedobject_id_sequenceid_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smparalleljob_s') }}
ORDER BY namedobject_id_sequenceid_, valid_from
