resource "azurerm_mssql_server" "sql-server" {
  name                         = "mysql-01-${var.environment}-${var.location}"
  resource_group_name          = azurerm_resource_group.utkarsh.name
  location                     = azurerm_resource_group.utkarsh.location
  version                      = "12.0"
  administrator_login          = "4dm1n157r470r"
  administrator_login_password = "4-v3ry-53cr37-p455w0rd"
  tags                         = local.tags
}


#create app db
resource "azurerm_mssql_database" "application-db" {
  count        = var.environment == "prod" ? 1 : 0
  name         = "mydb_app-$(var.environment)-$(var.location)"
  server_id    = azurerm_mssql_server.sql-server.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = 2
  sku_name     = "basic"
  tags         = local.tags

  # prevent the possibility of accidental data loss
  lifecycle {
    prevent_destroy = true
  }
}

#create app nlog-db
resource "azurerm_mssql_database" "nlog-db" {
  count        = var.environment == "prod" ? 1 : 0
  name         = "mydb_nlog-$(var.environment)-$(var.location)"
  server_id    = azurerm_mssql_server.sql-server.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = 2
  sku_name     = "basic"
  tags         = local.tags

  # prevent the possibility of accidental data loss
  lifecycle {
    prevent_destroy = true
  }
}


#create app findemo-db
resource "azurerm_mssql_database" "findemo-db" {

  count        = var.environment == "dev" ? 1 : 0
  name         = "mydb_findemo-$(var.environment)-$(var.location)"
  server_id    = azurerm_mssql_server.sql-server.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = 2
  sku_name     = "basic"
  tags         = local.tags

  # prevent the possibility of accidental data loss
  lifecycle {
    prevent_destroy = true
  }
}

#create app demo-db
resource "azurerm_mssql_database" "demo-db" {
  count        = var.environment == "dev" ? 1 : 0
  name         = "mydb_demo-$(var.environment)-$(var.location)"
  server_id    = azurerm_mssql_server.sql-server.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = 2
  sku_name     = "basic"
  tags         = local.tags

  # prevent the possibility of accidental data loss
  lifecycle {
    prevent_destroy = true
  }
}