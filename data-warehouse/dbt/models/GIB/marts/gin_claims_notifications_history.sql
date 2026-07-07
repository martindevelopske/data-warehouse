-- source: stg_gin_claims_notifications  pk: gcn_code
SELECT
  gcn_code,
  gcn_status,
  gcn_processed_date,
  gcn_time,
  gcn_risk_code,
  gcn_latitude,
  gcn_longitude,
  gcn_postal_code,
  gcn_town,
  gcn_road,
  gcn_road_no,
  gcn_risk_id,
  gcn_risk_description,
  gcn_risk_make,
  gcn_risk_model,
  gcn_impact_zones,
  gcn_maximum_force,
  gcn_magnitude,
  gcn_angle,
  gcn_severity,
  gcn_direction,
  gcn_longitude_before,
  gcn_time_before,
  gcn_latitude_before,
  gcn_direction_before,
  gcn_time_after,
  gcn_latitude_after,
  gcn_longitude_after,
  gcn_direction_after,
  gcn_data_report,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claims_notifications') }}
ORDER BY gcn_code, valid_from
