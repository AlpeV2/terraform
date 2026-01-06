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

resource "openstack_compute_volume_attach_v2" "vol0" {
  instance_id = openstack_compute_instance_v2.vm_test.id
  volume_id   = openstack_blockstorage_volume_v3.pamplemousse_nfs_vol0.id
}

resource "openstack_compute_volume_attach_v2" "vol1" {
  instance_id = openstack_compute_instance_v2.vm_test.id
  volume_id   = openstack_blockstorage_volume_v3.pamplemousse_nfs_vol1.id
}

resource "openstack_compute_volume_attach_v2" "vol2" {
  instance_id = openstack_compute_instance_v2.vm_test.id
  volume_id   = openstack_blockstorage_volume_v3.pamplemousse_nfs_vol2.id
}





resource "openstack_compute_instance_v2" "worker" {
  
  count       = 2
  
  
  name        = "pamplemousse-worker-${count.index}"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  # bien penser à mettre le nom de votre clé
  key_pair    = "nsj_vpn"
  security_groups = ["default",openstack_networking_secgroup_v2.secgroup_2.name]

  metadata = {
    type = "worker"
    groupe = "pamplemousse"
  }

}












