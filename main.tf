resource "openstack_compute_instance_v2" "vm_test" {
  name        = "une premiere instance"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  # bien penser à mettre le nom de votre clé
  key_pair    = "key_vm.pem"
  security_groups = ["default", data.openstack_networking_secgroup_v2.secgroup.name]
}