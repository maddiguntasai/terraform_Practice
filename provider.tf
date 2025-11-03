#Gcp Provider

provider "google" {
    credentials = file(var.gcp_svc_key)
    project = var.gcp_project1
    region = var. gcp_region
}

