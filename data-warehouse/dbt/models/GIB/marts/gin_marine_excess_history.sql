-- source: stg_gin_marine_excess  pk: me_code
SELECT
  me_code,
  me_ipu_code,
  me_ipu_pol_batch_no,
  me_construct_loss,
  me_excess_min,
  me_nominated_agn,
  me_excess_perc,
  me_tppd,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY me_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_marine_excess') }}
ORDER BY me_code, valid_from
