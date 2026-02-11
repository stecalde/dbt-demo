{{ config(
    file_format="iceberg"
    )
}}

WITH call_ranked AS (
  SELECT
    call_ext.*
    , ROW_NUMBER() OVER (ORDER BY call_ext.master_call_net_ec_contribution) AS rank_by_net_contribution
  FROM {{ ref('wh_calls_extension') }} AS call_ext
)

SELECT
  call_ranked.*
FROM call_ranked
WHERE rank_by_net_contribution <= 50
