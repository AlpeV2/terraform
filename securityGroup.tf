resource "openstack_networking_secgroup_v2" "secgroup_1" {
  name        = "pamplemousse-sg-controller"
}

resource "openstack_networking_secgroup_rule_v2" "secgroup_rule_1" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 6717
  port_range_max    = 6717
  remote_group_id   = openstack_networking_secgroup_v2.secgroup_2.id
  security_group_id = openstack_networking_secgroup_v2.secgroup_1.id
}




resource "openstack_networking_secgroup_v2" "secgroup_2" {
  name        = "pamplemousse-sg-worker"
}

resource "openstack_networking_secgroup_rule_v2" "secgroup_rule_2" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 6718
  port_range_max    = 6718
  remote_group_id   = openstack_networking_secgroup_v2.secgroup_2.id
  security_group_id = openstack_networking_secgroup_v2.secgroup_2.id
}

