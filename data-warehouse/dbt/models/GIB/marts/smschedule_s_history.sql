-- source: stg_smschedule_s  pk: namedobject_id_sequenceid_
SELECT
  namedobject_id_sequenceid_,
  namedobject_id_objecttype_,
  schedule_hasexpiration_,
  schedule_exp_date_,
  schedule_exp_tod_spm_,
  schedule_exp_tod_zone_,
  repeated_isimmediate_,
  repeated_starttime_date_,
  repeated_starttime_tod_spm_,
  repeated_starttime_tod_zone_,
  repeated_secondsinperiod_,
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
FROM {{ ref('stg_smschedule_s') }}
ORDER BY namedobject_id_sequenceid_, valid_from
