-- source: stg_cfc_pa_entire_book  pk: cfcpolicy
SELECT
  cfcpolicy,
  surname,
  othernames,
  pobox,
  town,
  inceptdt,
  paidto,
  paytyp,
  annualprem,
  semiannprem,
  qrtlyprem,
  si,
  monthprem,
  cfcagency,
  gispolicyno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfcpolicy ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_pa_entire_book') }}
ORDER BY cfcpolicy, valid_from
