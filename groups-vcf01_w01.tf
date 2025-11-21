data "nsxt_policy_vm" "vm14" {
  display_name = var.w01_vcenter
}

data "nsxt_policy_vm" "vm15" {
  display_name = var.w01_nsx_manager_a
}

#data "nsxt_policy_vm" "vm16" {
#  display_name = var.w01_nsx_manager_b
#}
#
#data "nsxt_policy_vm" "vm17" {
#  display_name = var.w01_nsx_manager_c
#}

resource "nsxt_policy_vm_tags" "vm14_tags" {
  instance_id = data.nsxt_policy_vm.vm14.id

  tag {
    scope = "w01"
    tag   = "vc01"
  }
}

resource "nsxt_policy_vm_tags" "vm15_tags" {
  instance_id = data.nsxt_policy_vm.vm15.id

  tag {
    scope = "w01"
    tag   = "nsx01"
  }
}

#resource "nsxt_policy_vm_tags" "vm16_tags" {
#  instance_id = data.nsxt_policy_vm.vm16.id
#
#  tag {
#    scope = "w01"
#    tag   = "nsx01"
#  }
#}
#
#resource "nsxt_policy_vm_tags" "vm17_tags" {
#  instance_id = data.nsxt_policy_vm.vm17.id
#
#  tag {
#    scope = "w01"
#    tag   = "nsx01"
#  }
#}

resource "nsxt_policy_group" "w01_vc" {
  nsx_id       = "W01_VC"
  display_name = "W01_VC"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "w01|vc01"
    }
  }
}

resource "nsxt_policy_group" "w01_nsx" {
  nsx_id       = "W01_NSX"
  display_name = "W01_NSX"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "w01|nsx01"
    }
  }
  
  conjunction {
    operator = "OR"
  }

  criteria {
    ipaddress_expression {
      ip_addresses = ["172.16.10.54-172.16.10.55"]
    }
  }
}

resource "nsxt_policy_group" "w01_edges" {
  nsx_id       = "W01_EDGES"
  display_name = "W01_EDGES"

  criteria {
    ipaddress_expression {
      ip_addresses = [var.w01_edges]
    }
  }
}

resource "nsxt_policy_group" "w01_hosts" {
  nsx_id       = "W01_HOSTS"
  display_name = "W01_HOSTS"

  criteria {
    ipaddress_expression {
      ip_addresses = [var.w01_hosts]
    }
  }
}

#VI (W01_WLD) workload domain SSP

#data "nsxt_policy_vm" "vm18" {
#  display_name = var.w01_sspi_vm
#}

#data "nsxt_policy_segment" "w01_ssp_dvpg" {
#  display_name = var.w01_ssp_dvpg
#}

#resource "nsxt_policy_vm_tags" "vm18_tags" {
#  instance_id = data.nsxt_policy_vm.vm18.id
#
#  tag {
#    scope = "w01"
#    tag   = "sspi01"
#  }
#}

#resource "nsxt_policy_group" "w01_sspi" {
#  nsx_id       = "W01_SSPI"
#  display_name = "W01_SSPI"
#  criteria {
#    condition {
#      member_type = "VirtualMachine"
#      key         = "Tag"
#      operator    = "EQUALS"
#      value       = "w01|sspi01"
#    }
#  }
#}

resource "nsxt_policy_group" "w01_ssp" {
  nsx_id       = "W01_SSP"
  display_name = "W01_SSP"

  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Name"
      operator    = "STARTSWITH"
      value       = "w01-ssp-"
    }
  }
}

#resource "nsxt_policy_group" "w01_sspm" {
#  nsx_id       = "W01_SSPM"
#  display_name = "W01_SSPM"
#  group_type   = "IPAddress"
#
#  criteria {
#    ipaddress_expression {
#      ip_addresses = [var.w01_sspm]
#    }
#  }
#}

resource "nsxt_policy_group" "vcf01_w01" {
  nsx_id       = "VCF01_W01"
  display_name = "VCF01_W01"

    criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "w01|"
    }
  }

  conjunction {
    operator = "OR"
  }

  criteria {
    path_expression {
      member_paths = [nsxt_policy_group.w01_nsx.path,nsxt_policy_group.w01_hosts.path,nsxt_policy_group.w01_edges.path,nsxt_policy_group.w01_ssp.path]
    }
  }
}
