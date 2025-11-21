data "nsxt_policy_vm" "vm1" {
  display_name = var.vcfops01
}

data "nsxt_policy_vm" "vm2" {
  display_name = var.vcfopslcm
}

data "nsxt_policy_vm" "vm3" {
  display_name = var.vcfops_logs
}

data "nsxt_policy_vm" "vm4" {
  display_name = var.vcfops_net
}

data "nsxt_policy_vm" "vm5" {
  display_name = var.vcfa01
}

resource "nsxt_policy_vm_tags" "vm1_tags" {
  instance_id = data.nsxt_policy_vm.vm1.id

  tag {
    scope = "vcf_fm"
    tag   = "ops"
  }
}

resource "nsxt_policy_vm_tags" "vm2_tags" {
  instance_id = data.nsxt_policy_vm.vm2.id

  tag {
    scope = "vcf_fm"
    tag   = "ops_fm"
  }
}

resource "nsxt_policy_vm_tags" "vm3_tags" {
  instance_id = data.nsxt_policy_vm.vm3.id

  tag {
    scope = "vcf_fm"
    tag   = "ops_log"
  }
}

resource "nsxt_policy_vm_tags" "vm4_tags" {
  instance_id = data.nsxt_policy_vm.vm4.id

  tag {
    scope = "vcf_fm"
    tag   = "ops_net"
  }
}

resource "nsxt_policy_vm_tags" "vm5_tags" {
  instance_id = data.nsxt_policy_vm.vm5.id

  tag {
    scope = "vcf_fm"
    tag   = "vcfa"
  }
}

resource "nsxt_policy_group" "vcf_ops" {
  nsx_id       = "VCF_OPS"
  display_name = "VCF_OPS"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf_fm|ops"
    }
  }
}

resource "nsxt_policy_group" "vcf_ops_fm" {
  nsx_id       = "VCF_OPS_FM"
  display_name = "VCF_OPS_FM"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf_fm|ops_fm"
    }
  }
}

resource "nsxt_policy_group" "vcf_ops_logs" {
  nsx_id       = "VCF_OPS_LOGS"
  display_name = "VCF_OPS_LOGS"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf_fm|ops_log"
    }
  }
}

resource "nsxt_policy_group" "vcf_ops_net" {
  nsx_id       = "VCF_OPS_NET"
  display_name = "VCF_OPS_NET"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf_fm|ops_net"
    }
  }
}

resource "nsxt_policy_group" "vcf_automation" {
  nsx_id       = "VCF_AUTOMATION"
  display_name = "VCF_AUTOMATION"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf_fm|vcfa"
    }
  }
}

resource "nsxt_policy_group" "vcf_fm" {
  nsx_id       = "VCF_FLEET_MGMT"
  display_name = "VCF_FLEET_MGMT"
  criteria {
    condition {
      member_type = "VirtualMachine"
      key         = "Tag"
      operator    = "EQUALS"
      value       = "vcf_fm|"
    }
  }
}

resource "nsxt_policy_group" "vcf_f" {
  nsx_id       = "VCF_FLEET"
  display_name = "VCF_FLEET"

  criteria {
    path_expression {
      member_paths = [nsxt_policy_group.vcf_fm.path,nsxt_policy_group.vcf01_mgmt.path,nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    }
  }
}