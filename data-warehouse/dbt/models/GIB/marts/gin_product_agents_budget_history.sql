-- source: stg_gin_product_agents_budget  pk: pabgt_code
SELECT
  pabgt_code,
  pabgt_uwyr,
  pabgt_pro_code,
  pabgt_agn_code,
  pabgt_jan_amt,
  pabgt_feb_amt,
  pabgt_mar_amt,
  pabgt_apr_amt,
  pabgt_may_amt,
  pabgt_jun_amt,
  pabgt_jul_amt,
  pabgt_aug_amt,
  pabgt_sep_amt,
  pabgt_oct_amt,
  pabgt_nov_amt,
  pabgt_dec_amt,
  pabgt_jan_comm,
  pabgt_feb_comm,
  pabgt_mar_comm,
  pabgt_apr_comm,
  pabgt_may_comm,
  pabgt_jun_comm,
  pabgt_jul_comm,
  pabgt_aug_comm,
  pabgt_sep_comm,
  pabgt_oct_comm,
  pabgt_nov_comm,
  pabgt_dec_comm,
  pabgt_jan_incur_claim,
  pabgt_feb_incur_claim,
  pabgt_mar_incur_claim,
  pabgt_apr_incur_claim,
  pabgt_may_incur_claim,
  pabgt_jun_incur_claim,
  pabgt_jul_incur_claim,
  pabgt_aug_incur_claim,
  pabgt_sep_incur_claim,
  pabgt_oct_incur_claim,
  pabgt_nov_incur_claim,
  pabgt_dec_incur_claim,
  pabgt_business_mix,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pabgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_product_agents_budget') }}
ORDER BY pabgt_code, valid_from
