provider "aws" {
  region = "us-east-1" 
}

resource "aws_servicecatalog_product" "helloworld" {
  name          = "HelloWorld-Terraform"
  owner         = "YourNameHere"
  product_type  = "CLOUD_FORMATION_TEMPLATE"

  provisioning_artifact_parameters {
    name           = "v1"
    type           = "TEMPLATE"
    description    = "Initial version"
    info = {
      LoadTemplateFromURL = "https://github.com/noelarz/helloworld/releases/download/v1.0/helloworld.tar.gz"
    }
  }
}

resource "aws_servicecatalog_portfolio" "demo_portfolio" {
  name          = "DemoPortfolio"
  description   = "Portfolio for HelloWorld Terraform Product"
  provider_name = "YourNameHere"
}

resource "aws_servicecatalog_portfolio_product_association" "association" {
  portfolio_id = aws_servicecatalog_portfolio.demo_portfolio.id
  product_id   = aws_servicecatalog_product.helloworld.id
}

resource "aws_servicecatalog_portfolio_share" "org_share" {
  portfolio_id = aws_servicecatalog_portfolio.demo_portfolio.id
  organization_node {
    type = "ORGANIZATION"
    value = "o-xxxxxxxxxx"  # Replace with your AWS Organization ID
  }
  share_tag_options = false
}
