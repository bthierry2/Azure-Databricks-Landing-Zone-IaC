# Azure Databricks platform as code

Deploys a secure, multi-environment Azure Databricks platform as code with Terraform, following Databricks' Azure Security Reference Architecture and Azure's hub-and-spoke network topology. The hub hosts shared services, while the spokes host the dev, test, and prod environments, each hosting their environment's Databricks workspace. Azure Pipelines promote changes through all three environments, deploying terraform for infrastructure and Declarative Automation Bundles (DABs) for workloads.


## Architecture

![Target architecture: one hub, three spokes](docs/target-architecture.png)

The Azure infrastructure follows Microsoft's hub-and-spoke topology, in which a hub hosts shared services and spokes connect to the hub to use them. Microsoft names development, testing and production environments as a typical use for it, with each environment in its own spoke. The goal is one hub hosting the firewall, private DNS zones and Key Vault, and three spokes hosting the dev, test and prod environments. Each spoke will contain its own virtual network, storage account, access connector and private endpoints, along with that environment's Databricks workspace.

## Folder structure
terraform/                             Azure and Databricks infrastructure
├── azure/                             Resource group, spoke network, storage
├── databricks/                        Databricks workspace
└── environments/                      dev.tfvars, test.tfvars, prod.tfvars
dbx_asset_bundles/                     Job, schema and notebook, with dev, test and prod targets
docs/                                  Architecture diagram
infrastructuredeploymentpipeline.yml   Infrastructure pipeline: Terraform plan and apply
dabsdeploymentpipeline.yml             DABs pipeline: bundle validate, deploy and run


## Deployment

Both infrastructure and workload changes are deployed through Azure DevOps pipelines across the three environments. Each environment has its own branch, and a merge into that branch deploys it.

Infrastructure pipeline: triggered by changes to the terraform directory or to the pipeline's own YAML file.
DABs pipeline: triggered by changes to the dbx_asset_bundles directory or to the pipeline's own YAML file.

## Today

Architecture: Azure DevOps pipelines deploying Azure Databricks and initial Databricks Asset Bundles

Each environment has its own:

Resource group and spoke virtual network, with two subnets delegated to Azure Databricks
Premium Databricks workspace deployed into that network (VNet injection), with no public IPs on cluster nodes
Unity Catalog catalog
Bundle deployment: a schema and the job trip_summary, which runs on serverless compute

The hub is not deployed yet, so the spokes have no outbound path and the workspace is reached over its public endpoint.

## Next

The next step is extending the networking and security: a hub with Azure Firewall controlling outbound traffic, and a Key Vault holding customer-managed keys. After that, a model serving endpoint deployed through the same pipelines.