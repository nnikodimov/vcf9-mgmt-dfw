data "nsxt_policy_vm" "vm6" {
  display_name = var.vcfops_cp
}

data "nsxt_policy_vm" "vm7" {
  display_name = var.vcfops_net_cn
}

data "nsxt_policy_vm" "vm8" {
  display_name = var.sddc
}

resource "nsxt_policy_vm_tags" "vm6_tags" {
  instance_id = data.nsxt_policy_vm.vm6.id

  tag {
    scope = "vcf01_m"
    tag   = "ops_cp"
  }
}

resource "nsxt_policy_vm_tags" "vm7_tags" {
  instance_id = data.nsxt_policy_vm.vm7.id

  tag {
    scope = "vcf01_m"
    tag   = "ops_net_cn"
  }
}

resource "nsxt_policy_vm_tags" "vm8_tags" {
  instance_id = data.nsxt_policy_vm.vm8.id

  tag {
    scope = "vcf01_m"
    tag   = "sddc"
  }
}

resource "nsxt_policy_group" "vcf01_ops_cp" {
  nsx_id       = "VCF01_OPS_CP"
  display_name = "VCF01_OPS_CP"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf01_m|ops_cp"
    }
  }
}

resource "nsxt_policy_group" "vcf01_ops_net_cn" {
  nsx_id       = "VCF01_OPS_NET_CN"
  display_name = "VCF01_OPS_NET_CN"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf01_m|ops_net_cn"
    }
  }
}

resource "nsxt_policy_group" "vcf01_sddc" {
  nsx_id       = "VCF01_SDDC"
  display_name = "VCF01_SDDC"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf01_m|sddc"
    }
  }
}

resource "nsxt_policy_group" "vcf01_mgmt" {
  nsx_id       = "VCF01_MGMT"
  display_name = "VCF01_MGMT"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf01_m|"
    }
  }
}