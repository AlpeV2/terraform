data "openstack_networking_secgroup_v2" "secgroup" {
  name = "srs-nfs-access"
}