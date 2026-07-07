-- source: stg_upr_opening_balance  pk: subclasscode
SELECT
  subclasscode,
  branchcode,
  currency,
  grossprem,
  grosscommout,
  grosscomminn,
  mantrtprem,
  mantrtcomm,
  quotatrtprem,
  quotatrtcomm,
  fstsurptrtprem,
  fstsurptrtcomm,
  secondsurptrtprem,
  secondsurptrtcomm,
  facretrtprem,
  facretrtcomm,
  facreintrtprem,
  facreintrtcomm,
  upr,
  ucrcomout,
  ucrcommin,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY subclasscode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_upr_opening_balance') }}
ORDER BY subclasscode, valid_from
