resource "openstack_networking_secgroup_v2" "secgroup_1" {
  name        = "pamplemousse-sg-controller"
}

resource "openstack_compute_instance_v2" "vm_test" {
  name        = "pamplemousse-controller"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  # bien penser à mettre le nom de votre clé
  key_pair    = "nsj_vpn"
  security_groups = ["default",openstack_networking_secgroup_v2.secgroup_1.name]

  metadata = {
    type = "controller"
    groupe = "pamplemousse"
  }
}


resource "openstack_networking_secgroup_v2" "secgroup_2" {
  name        = "pamplemousse-sg-worker"
}


resource "openstack_compute_instance_v2" "worker" {
  name        = "pamplemousse-worker-0"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  # bien penser à mettre le nom de votre clé
  key_pair    = "nsj_vpn"
  security_groups = ["default",openstack_networking_secgroup_v2.secgroup_2.name]

  metadata = {
    type = "controller"
    groupe = "pamplemousse"
  }

}












