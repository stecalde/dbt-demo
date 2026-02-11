{{ config(
    file_format="iceberg",
    clustered_by="project_id",
    buckets=2
) }}
{{ log(model, info=True) }}


SELECT
  {{ dbt_utils.generate_surrogate_key(['organisationID', 'projectID', 'order']) 
  }} AS project_participation_id
  , organisationID AS organisation_id
  , projectID AS project_id

  , name
  , shortName AS short_name
  , vatNumber AS vat_number
  , role
  , activityType AS activity_type
  , organizationURL AS organisation_url

  , street
  , city
  , postCode AS post_code
  , country
  , nutsCode AS nuts_code
  , SPLIT_PART(geolocation, ',', 1) AS geolocation_lat
  , SPLIT_PART(geolocation, ',', 2) AS geolocation_lon
  , projectAcronym AS project_acronym
  , rcn
  , contactForm AS contact_form_url

  --, active
  , SME AS is_sme
  , endOfParticipation AS has_ended_participation

  , order
  , ecContribution AS ec_contribution
  , netEcContribution AS net_ec_contribution
  , totalCost AS total_cost

  , TO_DATE(contentUpdateDate) AS content_update_date

FROM {{ source('first_poc', 'organisations') }}
