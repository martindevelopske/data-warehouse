-- source: stg_gin_livestock_clms  pk: lstk_code
SELECT
  lstk_code,
  lstk_breed,
  lstk_cmb_claim_no,
  lstk_insurer_tag,
  lstk_owner_mark,
  lstk_species,
  lstk_age,
  lstk_last_calv_dt,
  lstk_height,
  lstk_val_bfore_illnes,
  lstk_cause_of_death,
  lstk_post_mortem,
  lstk_full_att,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lstk_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_livestock_clms') }}
ORDER BY lstk_code, valid_from
