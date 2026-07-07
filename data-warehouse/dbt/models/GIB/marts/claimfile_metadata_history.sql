-- source: stg_claimfile_metadata  pk: claimno
SELECT
  claimno,
  lossdate,
  reportdate,
  pdt,
  scl,
  policyno,
  endorseno,
  cmb_ipu_property_id,
  lossdesc,
  agentcode,
  agentname,
  cltcode,
  clientsname,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claimno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_claimfile_metadata') }}
ORDER BY claimno, valid_from
