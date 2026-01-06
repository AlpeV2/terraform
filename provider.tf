# Define required providers
terraform {
required_version = ">= 0.14.0"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 1.53.0"
    }
  }
}

# Configure the OpenStack Provider
provider "openstack" {
  application_credential_id = "56b0550ae0b849d885042f242eee9244"
  application_credential_secret = "alpaynsj"
  auth_url    = "https://openstack-info.univ-lyon1.fr:5000/v3"
  region      = "RegionOne"
}
