provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_container_cluster" "primary" {
  name                      = "gke-lab-cluster"
  location                  = var.region            # regional
  deletion_protection       = false
  remove_default_node_pool  = true
  initial_node_count        = 1
  networking_mode           = "VPC_NATIVE"
}

resource "google_container_node_pool" "primary_nodes" {
  name       = "primary-pool"
  location   = var.region
  cluster    = google_container_cluster.primary.name
  node_count = 1
  node_config {
    machine_type = "e2-standard-2"
    oauth_scopes = ["https://www.googleapis.com/auth/cloud-platform"]
    # OS image defaults to Container-Optimized OS (amd64)
  }
}
