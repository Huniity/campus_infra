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


## DEVContainer dependencies and why?

- ** Terraform ** will be used to automate and make an easier reproducible method to create everything.
- ** Azure CLI ** to authenticate and use Azure in-line commands.
- ** GitHub CLI ** to wotk with GitHub in-line commands and workflows.

- ** Terraform Extension ** Autocomplete, validation and data formatation.
- ** YAML Extension ** Autocomplete, validation and data formatation.
- ** Azure Extension ** Authentication, Ressource group managing.