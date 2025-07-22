/*
 * # wanted-cloud/terraform-azure-search-resources
 * 
 * About
Terraform building block managing Azure AI Search resources via REST API provider.
 */

data "azurerm_search_service" "this" {
  name                = var.search_service_name
  resource_group_name = var.resource_group_name
}