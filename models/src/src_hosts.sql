WITH raw_hosts AS (
    SELECT 
    *
    FROM
    {{ source('airbnb', 'hosts')}}
)
SELECT
    id AS host_id,
    name AS host_name,
    is_superhost,
    created_at,
    updated_at
FROM 
    raw_hosts

/*
Note: 
To successfully execute dbt run command:
1. no semi colon at the end of the SQL statements in dbt models.
2. save your model in VS Code (command+s) before running dbt run command.
*/