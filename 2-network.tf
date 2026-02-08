# Explanation: Chewbacca builds the tunnels; Nihonmachi VPC is the NY clinic’s private street grid.
#  This is the VPC architecture
resource "google_compute_network" "nihonmachi_vpc01" {
  name                    = "nihonmachi-vpc01"
  auto_create_subnetworks = false
  #routing_mode                              = "GLOBAL"
  #bgp_best_path_selection_mode              = "STANDARD"
}
# This is the public subnet—because some resources may need internet access (NAT, bastion, etc).
resource "google_compute_subnetwork" "nihonmachi_subnet01" {
  name                     = "nihonmachi-subnet01"
  ip_cidr_range            = var.nihonmachi_subnet_cidr
  region                   = var.gcp_region
  network                  = google_compute_network.nihonmachi_vpc01.id
  private_ip_google_access = true
}

# Explanation: A private subnet—because medical staff don’t need the public internet to see PHI.
resource "google_compute_subnetwork" "nihonmachi_subnet02" {
  name                     = "nihonmachi-subnet02"
  ip_cidr_range            = var.nihonmachi_subnet_cidr2
  region                   = var.gcp_region
  network                  = google_compute_network.nihonmachi_vpc01.id
 # private_ip_google_access = true
  
  purpose = "REGIONAL_MANAGED_PROXY"
  role    = "ACTIVE"
}

