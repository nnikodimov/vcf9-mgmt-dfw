resource "nsxt_policy_security_policy" "vcf_ext_environment" {
  display_name = "VCF Fleet External Zones"
  description  = "VCF Fleet External Zones"
  category     = "Environment"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 1

  rule {
    display_name       = "Bastion to VCF Fleet"
    source_groups      = [nsxt_policy_group.bastion.path]
    destination_groups = [nsxt_policy_group.vcf_f.path]
    services           = [data.nsxt_policy_service.https.path,data.nsxt_policy_service.ssh.path,data.nsxt_policy_service.icmp_all.path,data.nsxt_policy_service.rdp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "Tools to VCF Fleet"
    source_groups      = [nsxt_policy_group.tools.path]
    destination_groups = [nsxt_policy_group.vcf_f.path]
    services           = [data.nsxt_policy_service.https.path,data.nsxt_policy_service.ssh.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "VCF Automation Cloud User Access"
    destination_groups = [nsxt_policy_group.vcf_automation.path]
    services           = [data.nsxt_policy_service.https.path]
    profiles           = [data.nsxt_policy_context_profile.cxt_ssl.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "VCF01 Backup Traffic"
    source_groups      = [nsxt_policy_group.vcf_f.path]
    destination_groups = [nsxt_policy_group.backup_svc.path]
    services           = [data.nsxt_policy_service.ssh.path,data.nsxt_policy_service.ftp.path,data.nsxt_policy_service.icmp_all.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "VCF01 Mail Server Traffic"
    source_groups      = [nsxt_policy_group.vcf_f.path]
    destination_groups = [nsxt_policy_group.smtp_svc.path]
    services           = [data.nsxt_policy_service.smtp.path,data.nsxt_policy_service.smtp_tls.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "Broadcom Depot Traffic"
    source_groups      = [nsxt_policy_group.vcf_f.path]
    services           = [data.nsxt_policy_service.https.path]
    profiles           = [nsxt_policy_context_profile.internet_fqdns.path]
    action             = "ALLOW"
    logged             = false
  }
}

resource "nsxt_policy_security_policy" "vcf_fm_environment" {
  display_name = "VCF Fleet Management Policy"
  description  = "VCF Fleet Management Policy"
  category     = "Environment"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 2

  rule {
    display_name       = "VCF Fleet Management Intra Zone Traffic"
    source_groups      = [nsxt_policy_group.vcf_fm.path]
    destination_groups = [nsxt_policy_group.vcf_fm.path]
    scope              = [nsxt_policy_group.vcf_fm.path]
    action             = "JUMP_TO_APPLICATION"
    logged             = false
  }

    rule {
    display_name       = "VCF Automation to Workload Domains"
    source_groups      = [nsxt_policy_group.vcf_automation.path]
    destination_groups = [nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    scope              = [nsxt_policy_group.vcf_automation.path,nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "VCF Ops Cloud Proxy to VCF Ops"
    source_groups      = [nsxt_policy_group.vcf01_ops_cp.path]
    destination_groups = [nsxt_policy_group.vcf_ops.path,nsxt_policy_group.vcf_ops_fm.path]
    scope              = [nsxt_policy_group.vcf01_ops_cp.path,nsxt_policy_group.vcf_ops.path,nsxt_policy_group.vcf_ops_fm.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "VCF Ops for Net Collector to VCF Ops for Net"
    source_groups      = [nsxt_policy_group.vcf01_ops_net_cn.path]
    destination_groups = [nsxt_policy_group.vcf_ops_net.path]
    scope              = [nsxt_policy_group.vcf01_ops_net_cn.path,nsxt_policy_group.vcf_ops_net.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "VCF Fleet Management Lock Down"
    scope              = [nsxt_policy_group.vcf_fm.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "vcf_fm"
  }
}

resource "nsxt_policy_security_policy" "vcf_mgmt_environment" {
  display_name = "VCF01 Management Policy"
  description  = "VCF01 Management Policy"
  category     = "Environment"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 3

  rule {
    display_name       = "VCF01 Management Intra Zone Traffic"
    source_groups      = [nsxt_policy_group.vcf01_mgmt.path]
    destination_groups = [nsxt_policy_group.vcf01_mgmt.path]
    scope              = [nsxt_policy_group.vcf01_mgmt.path]
    action             = "JUMP_TO_APPLICATION"
    logged             = false
  }

  rule {
    display_name       = "SDDC Manager to Workload Domains"
    source_groups      = [nsxt_policy_group.vcf01_sddc.path]
    destination_groups = [nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    services           = [data.nsxt_policy_service.https.path,data.nsxt_policy_service.ssh.path,nsxt_policy_service.tcp_5480.path,data.nsxt_policy_service.icmp_all.path]
    scope              = [nsxt_policy_group.vcf01_sddc.path,nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    action             = "ALLOW"
    logged             = false
  } 

  rule {
    display_name       = "VCF Ops Cloud Proxy to Workload Domains"
    source_groups      = [nsxt_policy_group.vcf01_ops_cp.path]
    destination_groups = [nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    services           = [data.nsxt_policy_service.https.path]
    scope              = [nsxt_policy_group.vcf01_ops_cp.path,nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    action             = "ALLOW"
    logged             = false
  } 
  
    rule {
    display_name       = "VCF Ops for Net Collector to Workload Domains"
    source_groups      = [nsxt_policy_group.vcf01_ops_net_cn.path]
    destination_groups = [nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    services           = [data.nsxt_policy_service.https.path]
    scope              = [nsxt_policy_group.vcf01_ops_net_cn.path,nsxt_policy_group.vcf01_m01.path,nsxt_policy_group.vcf01_w01.path]
    action             = "ALLOW"
    logged             = false
  } 

  rule {
    display_name       = "VCF01 Management Lock Down"
    scope              = [nsxt_policy_group.vcf01_mgmt.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "vcf01_mgmt"
  }
}

resource "nsxt_policy_security_policy" "vcf_m01_environment" {
  display_name = "VCF Management Domain Policy"
  description  = "VCF Management Domain Policy"
  category     = "Environment"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 4

  rule {
    display_name       = "VCF Management Domain Intra Zone Traffic"
    source_groups      = [nsxt_policy_group.vcf01_m01.path]
    destination_groups = [nsxt_policy_group.vcf01_m01.path]
    scope              = [nsxt_policy_group.vcf01_m01.path]
    action             = "JUMP_TO_APPLICATION"
    logged             = false
  }

  rule {
    display_name       = "VCF Management Domain Lock Down"
    scope              = [nsxt_policy_group.vcf01_m01.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "vcf01_m01"
  }
}

resource "nsxt_policy_security_policy" "vcf_w01_environment" {
  display_name = "VCF Workload Domain 01 Policy"
  description  = "VCF Workload Domain 01 Policy"
  category     = "Environment"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 5

  rule {
    display_name       = "VCF Workload 01 Domain Intra Zone Traffic"
    source_groups      = [nsxt_policy_group.vcf01_w01.path]
    destination_groups = [nsxt_policy_group.vcf01_w01.path]
    scope              = [nsxt_policy_group.vcf01_w01.path]
    action             = "JUMP_TO_APPLICATION"
    logged             = false
  }

    rule {
    display_name       = "VCF Workload 01 Domain Lock Down"
    scope              = [nsxt_policy_group.vcf01_w01.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "vcf01_w01"
  }
}

