resource "openstack_blockstorage_volume_v3" "pamplemousse_nfs_vol0" {
  name        = "pamplemousse-nfs-vol0"
  region      = "RegionOne"
  size        = 10
}

resource "openstack_blockstorage_volume_v3" "pamplemousse_nfs_vol1" {
  name        = "pamplemousse-nfs-vol1"
  region      = "RegionOne"
  size        = 10
}

resource "openstack_blockstorage_volume_v3" "pamplemousse_nfs_vol2" {
  name        = "pamplemousse-nfs-vol2"
  region      = "RegionOne"
  size        = 10
}