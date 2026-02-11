{{ config(
    file_format="iceberg",
    clustered_by="project_id",
    buckets=2
) }}
    
SELECT
  id as project_id
  , rcn
  , grantDoi AS grant_doi

  , frameworkProgramme AS framework_programme
  , fundingScheme AS funding_scheme
  , topics
  , legalBasis AS legal_basis
  , SPLIT(keywords, ',') AS keywords
  , title
  , acronym
  , masterCall AS master_call
  , subCall AS sub_call
  , objective
  , status

  , ecMaxContribution AS ec_max_contribution
  , totalCost AS total_cost
 
  , TO_DATE(startDate) AS start_date
  , TO_DATE(endDate) AS end_date
  , TO_DATE(ecSignatureDate) AS ec_signature_date
  , TO_DATE(contentUpdateDate) AS content_update_date
FROM {{ source('first_poc', 'projects') }}
