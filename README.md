<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azure-search-resources

About

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.9)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (5.7.0)

- <a name="requirement_restapi"></a> [restapi](#requirement\_restapi) (2.0.1)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (5.7.0)

- <a name="provider_restapi"></a> [restapi](#provider\_restapi) (2.0.1)

## Required Inputs

The following input variables are required:

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: Name of the resource group in which the Azure Search service will be created.

Type: `string`

### <a name="input_search_service_name"></a> [search\_service\_name](#input\_search\_service\_name)

Description: Name of the Azure Search service.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_data_sources"></a> [data\_sources](#input\_data\_sources)

Description: List of data sources to create in the Azure Search Service.

Type:

```hcl
list(object({
    name        = string
    description = optional(string)
    type        = string
    credentials = object({
      connectionString = string
    })
    container = object({
      name  = string
      query = optional(string)
    })
    dataChangeDetectionPolicy   = optional(any)
    dataDeletionDetectionPolicy = optional(any)
    encryptionKey               = optional(any)
  }))
```

Default: `[]`

### <a name="input_indexers"></a> [indexers](#input\_indexers)

Description: A list of indexer objects for Azure Cognitive Search indexers. Each object should conform to the API schema:
- name (string, required): The name of the indexer.
- dataSourceName (string, required): The name of the datasource from which this indexer reads data.
- targetIndexName (string, required): The name of the index to which this indexer writes data.
- description (string, optional): The description of the indexer.
- disabled (bool, optional): Whether the indexer is disabled.
- schedule (object, optional): The schedule for this indexer.
- parameters (object, optional): Parameters for indexer execution.
- encryptionKey (object, optional): Encryption key for the indexer.
- fieldMappings (list(object), optional): Field mappings from data source to index.
- outputFieldMappings (list(object), optional): Output field mappings after enrichment.
- skillsetName (string, optional): The name of the skillset executing with this indexer.
- etag (string, optional): ETag for concurrency control.

Type:

```hcl
list(object({
    name                = string
    dataSourceName      = string
    targetIndexName     = string
    description         = optional(string)
    disabled            = optional(bool)
    schedule            = optional(any)
    parameters          = optional(any)
    encryptionKey       = optional(any)
    fieldMappings       = optional(list(any))
    outputFieldMappings = optional(list(any))
    skillsetName        = optional(string)
    etag                = optional(string)
  }))
```

Default: `[]`

### <a name="input_indexes"></a> [indexes](#input\_indexes)

Description: A list of index objects for Azure Cognitive Search indexes. Each object should conform to the API schema:
- name (string, required): The name of the index.
- fields (list(object), required): List of field definitions (see API for structure).
- scoringProfiles (list(object), optional): Scoring profiles for the index.
- defaultScoringProfile (string, optional): Default scoring profile name.
- suggesters (list(object), optional): Suggesters for the index.
- analyzers (list(object), optional): Analyzers for the index.
- tokenizers (list(object), optional): Tokenizers for the index.
- tokenFilters (list(object), optional): Token filters for the index.
- charFilters (list(object), optional): Character filters for the index.
- corsOptions (object, optional): CORS options for the index.
- encryptionKey (object, optional): Encryption key for the index.
- similarity (object, optional): Similarity algorithm for the index.
- semantic (object, optional): Semantic settings for the index.
- vectorSearch (object, optional): Vector search configuration for the index.
- etag (string, optional): ETag for concurrency control.

Type:

```hcl
list(object({
    name                  = string
    fields                = list(any) # Use 'any' for flexibility, or define a detailed object if needed
    scoringProfiles       = optional(list(any))
    defaultScoringProfile = optional(string)
    suggesters            = optional(list(any))
    analyzers             = optional(list(any))
    tokenizers            = optional(list(any))
    tokenFilters          = optional(list(any))
    charFilters           = optional(list(any))
    corsOptions           = optional(any)
    encryptionKey         = optional(any)
    similarity            = optional(any)
    semantic              = optional(any)
    vectorSearch          = optional(any)
    etag                  = optional(string)
  }))
```

Default: `[]`

### <a name="input_location"></a> [location](#input\_location)

Description: Location of the resource group in which the Azure Search service will be created, if not set it will be the same as the resource group.

Type: `string`

Default: `""`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_skillsets"></a> [skillsets](#input\_skillsets)

Description: A list of skillset objects for Azure Cognitive Search skillsets. Each object should conform to the API schema:
- name (string, required): The name of the skillset.
- skills (list(object), required): List of skill definitions (see API for structure).
- description (string, optional): Description of the skillset.
- cognitive\_services (object, optional): Cognitive services account details.
- encryption\_key (object, optional): Encryption key definition.
- index\_projections (object, optional): Index projections definition.
- knowledge\_store (object, optional): Knowledge store definition.
- etag (string, optional): ETag for concurrency control.
- allow\_skillset\_debugging (bool, optional): Enable skillset debugging.

Type:

```hcl
list(object({
    name                     = string
    skills                   = list(any) # Use 'any' for flexibility, or define a detailed object if needed
    description              = optional(string)
    cognitive_services       = optional(any)
    encryption_key           = optional(any)
    index_projections        = optional(any)
    knowledge_store          = optional(any)
    etag                     = optional(string)
    allow_skillset_debugging = optional(bool)
  }))
```

Default: `[]`

## Outputs

No outputs.

## Resources

The following resources are used by this module:

- [restapi_object.search_datasource](https://registry.terraform.io/providers/mastercard/restapi/2.0.1/docs/resources/object) (resource)
- [restapi_object.search_index](https://registry.terraform.io/providers/mastercard/restapi/2.0.1/docs/resources/object) (resource)
- [restapi_object.search_indexer](https://registry.terraform.io/providers/mastercard/restapi/2.0.1/docs/resources/object) (resource)
- [restapi_object.search_skillset](https://registry.terraform.io/providers/mastercard/restapi/2.0.1/docs/resources/object) (resource)
- [azurerm_resource_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/5.7.0/docs/data-sources/resource_group) (data source)
- [azurerm_search_service.this](https://registry.terraform.io/providers/hashicorp/azurerm/5.7.0/docs/data-sources/search_service) (data source)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/..."
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "template" {
    source = "../.."
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->