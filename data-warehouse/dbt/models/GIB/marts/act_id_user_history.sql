-- source: stg_act_id_user  pk: id_
SELECT
  id_,
  rev_,
  first_,
  last_,
  email_,
  pwd_,
  salt_,
  lock_exp_time_,
  attempts_,
  picture_id_,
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
FROM {{ ref('stg_act_id_user') }}
ORDER BY id_, valid_from
