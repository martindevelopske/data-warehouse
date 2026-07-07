-- source: stg_gin_fid_past_dets  pk: fdgp_code
SELECT
  fdgp_code,
  fdgp_wef,
  fdgp_wet,
  fdgp_position_held,
  fdgp_reason_left,
  fdgp_referee_name,
  fdgp_referee_addrs,
  fdgp_unemloyment_wef,
  fdgp_unemloyment_wet,
  fdgp_unrelated_referee,
  fdgp_unrelated_occupation,
  fdgp_unrelated_address,
  fdgp_fdg_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fdgp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fid_past_dets') }}
ORDER BY fdgp_code, valid_from
