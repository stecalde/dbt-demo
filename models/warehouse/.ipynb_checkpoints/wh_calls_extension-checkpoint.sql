{{ config(
    file_format="iceberg"
) }}

WITH calls_extension AS (
  SELECT
    project.master_call
    , COUNT(DISTINCT proj_part.organisation_id) AS n_adhering_organisations
    , COUNT(DISTINCT proj_part.country) AS n_involved_countries
    , SUM(proj_part.total_cost) AS master_call_total_cost
    , SUM(proj_part.net_ec_contribution) AS master_call_net_ec_contribution
    
  FROM {{ ref('stg_projects') }} AS project
  INNER JOIN {{ ref('stg_project_participations') }} AS proj_part
    ON project.project_id = proj_part.project_id
  GROUP BY project.master_call
)

SELECT
 {{ dbt_utils.generate_surrogate_key(['master_call']) }} AS call_extension_id
 , master_call
 , n_adhering_organisations
 , n_involved_countries
 , master_call_total_cost
 , master_call_net_ec_contribution
FROM calls_extension
