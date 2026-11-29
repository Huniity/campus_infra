# Infrastructure Repo

## How does it work?

This repo will create all the resource needed for the project to work.
So it will create: 
    - ** Azure Resource Group ** for all environments and micro service.
    - ** Azure Cosmos DB ** for all microservices with their own containers under one unique database table.
    - ** Azure App Insights ** for all microservices for metrics and logs.
    - ** Azure Static Web App ** for the frontend app to be hosted under azure.
    - ** Azure Event Grid ** for notifications on what's happening to our app.
    - ** Azure Function App ** for the APIs to be hosted under function app.