resource "nsxt_policy_security_policy" "vcfops_policy" {
  display_name = "VCF Operations Policy"
  description  = "VCF Operations Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 1

  rule {
    display_name       = "VCF Ops to VCF Ops Fleet Management and vice versa"
    source_groups      = [nsxt_policy_group.vcf_ops.path,nsxt_policy_group.vcf_ops_fm.path]
    destination_groups = [nsxt_policy_group.vcf_ops.path,nsxt_policy_group.vcf_ops_fm.path]
    scope              = [nsxt_policy_group.vcf_ops.path,nsxt_policy_group.vcf_ops_fm.path]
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
    display_name       = "VCF Operations Lock Down"
    scope              = [nsxt_policy_group.vcf01_ops_cp.path,nsxt_policy_group.vcf_ops.path,nsxt_policy_group.vcf_ops_fm.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "vcf_ops"
  }
}

resource "nsxt_policy_security_policy" "vcfops_logs_policy" {
  display_name = "VCF Operations for Logs Policy"
  description  = "VCF Operations for Logs Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 2

  rule {
    display_name       = "VCF Operations for Logs Lock Down"
    scope              = [nsxt_policy_group.vcf_ops_logs.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "vcf_ops_logs"
  }
}

resource "nsxt_policy_security_policy" "vcfops_net_policy" {
  display_name = "VCF Operations for Networks Policy"
  description  = "VCF Operations for Networks Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 3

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
    display_name       = "VCF Operations for Networks Lock Down"
    scope              = [nsxt_policy_group.vcf01_ops_net_cn.path,nsxt_policy_group.vcf_ops_net.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "vcf_ops_net"
  }
}

resource "nsxt_policy_security_policy" "vcfa_policy" {
  display_name = "VCF Automation Policy"
  description  = "VCF Automation Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 4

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
    display_name       = "VCF Automation Lock Down"
    scope              = [nsxt_policy_group.vcf_automation.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "vcfa"
  }
}

resource "nsxt_policy_security_policy" "m01_ssp_policy" {
  display_name = "Management Domain SSP Policy"
  description  = "Management Domain SSP Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 5

  rule {
    display_name       = "SSPI and SSPs to vCenter"
    source_groups      = [nsxt_policy_group.m01_sspi.path,nsxt_policy_group.m01_ssp.path]
    destination_groups = [nsxt_policy_group.m01_vc.path]
    services           = [data.nsxt_policy_service.https.path]
    scope              = [nsxt_policy_group.m01_vc.path,nsxt_policy_group.m01_sspi.path,nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "SSP to NSX Manager"
    source_groups      = [nsxt_policy_group.m01_ssp.path]
    destination_groups = [nsxt_policy_group.m01_nsx.path]
    services           = [data.nsxt_policy_service.https.path]
    scope              = [nsxt_policy_group.m01_nsx.path,nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "SSPI to SSP"
    source_groups      = [nsxt_policy_group.m01_sspi.path]
    destination_groups = [nsxt_policy_group.m01_ssp.path]
    services           = [nsxt_policy_service.tcp_6443.path,data.nsxt_policy_service.https.path]
    scope              = [nsxt_policy_group.m01_sspi.path,nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "SSP to SSPI Registry"
    source_groups      = [nsxt_policy_group.m01_ssp.path]
    destination_groups = [nsxt_policy_group.m01_sspi.path]
    services           = [data.nsxt_policy_service.https.path]
    scope              = [nsxt_policy_group.m01_sspi.path,nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "SSP Ingestion"
    source_groups      = [nsxt_policy_group.m01_nsx.path,nsxt_policy_group.m01_hosts.path,nsxt_policy_group.m01_edges.path]
    destination_groups = [nsxt_policy_group.m01_sspm.path]
    services           = [data.nsxt_policy_service.https.path,nsxt_policy_service.tcp_9092.path]
    scope              = [nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "SSP Feeds"
    source_groups      = [nsxt_policy_group.m01_ssp.path]
    services           = [data.nsxt_policy_service.https.path]
    scope              = [nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "SSP to SIEM Server"
    source_groups      = [nsxt_policy_group.m01_ssp.path]
    destination_groups = [nsxt_policy_group.siem_svc.path]
    services           = [data.nsxt_policy_service.https.path]
    scope              = [nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "SSP Internal"
    source_groups      = [nsxt_policy_group.m01_ssp.path]
    destination_groups = [nsxt_policy_group.m01_ssp.path]
    scope              = [nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = false
  }

  rule {
    display_name       = "Management Domain SSP Lock Down"
    scope              = [nsxt_policy_group.m01_sspi.path,nsxt_policy_group.m01_ssp.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "m01_ssp"
  }
}

resource "nsxt_policy_security_policy" "m01_avi_policy" {
  display_name = "Management Domain Avi Policy"
  description  = "Management Domain Avi Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 6

  rule {
    display_name       = "Avi to vCenetr"
    source_groups      = [nsxt_policy_group.m01_avi.path]
    destination_groups = [nsxt_policy_group.m01_vc.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_avi.path,nsxt_policy_group.m01_vc.path]
    logged             = false
  }

  rule {
    display_name       = "Avi to NSX"
    source_groups      = [nsxt_policy_group.m01_avi.path]
    destination_groups = [nsxt_policy_group.m01_nsx.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_avi.path,nsxt_policy_group.m01_nsx.path]
    logged             = false
  }

  rule {
    display_name       = "Avi to NSX"
    source_groups      = [nsxt_policy_group.m01_avi.path]
    destination_groups = [nsxt_policy_group.m01_hosts.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_avi.path]
    logged             = false
  }

  rule {
    display_name       = "Avi to SE Management"
    source_groups      = [nsxt_policy_group.m01_avi.path]
    destination_groups = [nsxt_policy_group.m01_avi_se.path]
    services           = [nsxt_policy_service.tcp_8443.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_avi.path,nsxt_policy_group.m01_avi_se.path]
    logged             = false
  }

  rule {
    display_name       = "SE Management to Avi"
    source_groups      = [nsxt_policy_group.m01_avi_se.path]
    destination_groups = [nsxt_policy_group.m01_avi.path]
    services           = [data.nsxt_policy_service.ssh.path,nsxt_policy_service.tcp_8443.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_avi.path,nsxt_policy_group.m01_avi_se.path]
    logged             = false
  }

  rule {
    display_name       = "Avi Lock Down"
    scope              = [nsxt_policy_group.m01_avi.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "m01_avi"
  }
}

resource "nsxt_policy_security_policy" "m01_vc_policy" {
  display_name = "Menagement Domain vCenter Policy"
  description  = "Menagement Domain vCenter Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 7

  rule {
    display_name       = "vCenter to Hosts"
    source_groups      = [nsxt_policy_group.m01_vc.path]
    destination_groups = [nsxt_policy_group.m01_hosts.path]
    services           = [data.nsxt_policy_service.update_manager.path,data.nsxt_policy_service.icmp_all.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_vc.path,]
    logged             = false
  }

  rule {
    display_name       = "Hosts to vCenter"
    source_groups      = [nsxt_policy_group.m01_hosts.path]
    destination_groups = [nsxt_policy_group.m01_vc.path]
    services           = [data.nsxt_policy_service.https.path,data.nsxt_policy_service.tcp_9087.path,data.nsxt_policy_service.tcp_9084.path,data.nsxt_policy_service.udp_902.path,nsxt_policy_service.tcp_6500.path,nsxt_policy_service.tcp_6501_6502.path,nsxt_policy_service.tcp_7475_7476.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_vc.path,]
    logged             = false
  }

  rule {
    display_name       = "vCenter to NSX"
    source_groups      = [nsxt_policy_group.m01_vc.path]
    destination_groups = [nsxt_policy_group.m01_nsx.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_vc.path]
    logged             = false
  }

  rule {
    display_name       = "NSX to vCenter"
    source_groups      = [nsxt_policy_group.m01_nsx.path]
    destination_groups = [nsxt_policy_group.m01_vc.path]
    services           = [data.nsxt_policy_service.https.path,data.nsxt_policy_service.http.path,data.nsxt_policy_service.tcp_9087.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.m01_vc.path]
    logged             = false
  }

  rule {
    display_name       = "vCenter Lock Down"
    scope              = [nsxt_policy_group.m01_vc.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "m01_vc"
  }
}

#resource "nsxt_policy_security_policy" "w01_ssp_policy" {
#  display_name = "Workload Domain 01 SSP Policy"
#  description  = "Control VI workload domain SSP traffic"
#  category     = "Environment"
#  locked       = false
#  stateful     = true
#  tcp_strict   = true
#  sequence_number = 8

#  rule {
#    display_name       = "SSP to NSX Manager"
#    source_groups      = [nsxt_policy_group.w01_ssp.path]
#    destination_groups = [nsxt_policy_group.w01_nsx.path]
#    services           = [data.nsxt_policy_service.https.path]
#    scope              = [nsxt_policy_group.w01_nsx.path,nsxt_policy_group.w01_ssp.path]
#    action             = "ALLOW"
#    logged             = false
#  }

#  rule {
#    display_name       = "SSPI to SSP"
#    source_groups      = [nsxt_policy_group.w01_sspi.path]
#    destination_groups = [nsxt_policy_group.w01_ssp.path]
#    services           = [nsxt_policy_service.tcp_6443.path,data.nsxt_policy_service.https.path]
#    scope              = [nsxt_policy_group.w01_sspi.path,nsxt_policy_group.w01_ssp.path]
#    action             = "ALLOW"
#    logged             = false
#  }
#
#  rule {
#    display_name       = "SSP to SSPI Registry"
#    source_groups      = [nsxt_policy_group.w01_ssp.path]
#    destination_groups = [nsxt_policy_group.w01_sspi.path]
#    services           = [data.nsxt_policy_service.https.path]
#    scope              = [nsxt_policy_group.w01_sspi.path,nsxt_policy_group.w01_ssp.path]
#    action             = "ALLOW"
#    logged             = false
#  }

#  rule {
#    display_name       = "SSP Ingestion"
#    source_groups      = [nsxt_policy_group.w01_nsx.path,nsxt_policy_group.w01_hosts.path,nsxt_policy_group.w01_edges.path]
#    destination_groups = [nsxt_policy_group.w01_sspm.path]
#    services           = [data.nsxt_policy_service.https.path,nsxt_policy_service.tcp_9092.path]
#    scope              = [nsxt_policy_group.w01_nsx.path,nsxt_policy_group.w01_ssp.path]
#    action             = "ALLOW"
#    logged             = false
#  }
#
#  rule {
#    display_name       = "SSP Feeds"
#    source_groups      = [nsxt_policy_group.w01_ssp.path]
#    services           = [data.nsxt_policy_service.https.path]
#    scope              = [nsxt_policy_group.w01_ssp.path]
#    action             = "ALLOW"
#    logged             = false
#  }
#
#  rule {
#    display_name       = "SSP to SIEM Server"
#    source_groups      = [nsxt_policy_group.w01_ssp.path]
#    destination_groups = [nsxt_policy_group.siem_svc.path]
#    services           = [data.nsxt_policy_service.https.path]
#    scope              = [nsxt_policy_group.w01_ssp.path]
#    action             = "ALLOW"
#    logged             = false
#  }
#
#  rule {
#    display_name       = "SSP Internal"
#    source_groups      = [nsxt_policy_group.w01_ssp.path]
#    destination_groups = [nsxt_policy_group.w01_ssp.path]
#    scope              = [nsxt_policy_group.w01_ssp.path]
#    action             = "ALLOW"
#    logged             = false
#  }
#}

resource "nsxt_policy_security_policy" "w01_avi_policy" {
  display_name = "Workload Domain 01 Avi Policy"
  description  = "Workload Domain 01 Avi Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 9

  rule {
    display_name       = "Avi to vCenetr"
    source_groups      = [nsxt_policy_group.w01_avi.path]
    destination_groups = [nsxt_policy_group.w01_vc.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_avi.path,nsxt_policy_group.w01_vc.path]
    logged             = false
  }

  rule {
    display_name       = "Avi to NSX"
    source_groups      = [nsxt_policy_group.w01_avi.path]
    destination_groups = [nsxt_policy_group.w01_nsx.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_avi.path,nsxt_policy_group.w01_nsx.path]
    logged             = false
  }

  rule {
    display_name       = "Avi to ESX"
    source_groups      = [nsxt_policy_group.w01_avi.path]
    destination_groups = [nsxt_policy_group.w01_hosts.path]
    services           = [data.nsxt_policy_service.https.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_avi.path]
    logged             = false
  }

  rule {
    display_name       = "Avi to SE Management"
    source_groups      = [nsxt_policy_group.w01_avi.path]
    destination_groups = [nsxt_policy_group.w01_avi_se.path]
    services           = [nsxt_policy_service.tcp_8443.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_avi.path,nsxt_policy_group.w01_avi_se.path]
    logged             = false
  }

  rule {
    display_name       = "SE Management to Avi"
    source_groups      = [nsxt_policy_group.w01_avi_se.path]
    destination_groups = [nsxt_policy_group.w01_avi.path]
    services           = [data.nsxt_policy_service.ssh.path,nsxt_policy_service.tcp_8443.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_avi.path,nsxt_policy_group.w01_avi_se.path]
    logged             = false
  }

  rule {
    display_name       = "Avi Lock Down"
    scope              = [nsxt_policy_group.w01_avi.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "w01_avi"
  }
}

resource "nsxt_policy_security_policy" "w01_vc_policy" {
  display_name = "Workload Domain 01 vCenter Policy"
  description  = "Workload Domain 01 vCenter Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 10

  rule {
    display_name       = "vCenter to Hosts"
    source_groups      = [nsxt_policy_group.w01_vc.path]
    destination_groups = [nsxt_policy_group.w01_hosts.path]
    services           = [data.nsxt_policy_service.update_manager.path,data.nsxt_policy_service.icmp_all.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_vc.path,]
    logged             = false
  }

  rule {
    display_name       = "Hosts to vCenter"
    source_groups      = [nsxt_policy_group.w01_hosts.path]
    destination_groups = [nsxt_policy_group.w01_vc.path]
    services           = [data.nsxt_policy_service.https.path,data.nsxt_policy_service.tcp_9087.path,data.nsxt_policy_service.tcp_9084.path,data.nsxt_policy_service.udp_902.path,nsxt_policy_service.tcp_6500.path,nsxt_policy_service.tcp_6501_6502.path,nsxt_policy_service.tcp_7475_7476.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_vc.path,]
    logged             = false
  }
  
  rule {
    display_name       = "vCenter and NSX"
    source_groups      = [nsxt_policy_group.w01_vc.path,nsxt_policy_group.w01_nsx.path]
    destination_groups = [nsxt_policy_group.w01_vc.path,nsxt_policy_group.w01_nsx.path]
    services           = [data.nsxt_policy_service.https.path,data.nsxt_policy_service.http.path,data.nsxt_policy_service.tcp_9087.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_vc.path,nsxt_policy_group.w01_nsx.path]
    logged             = false
  }

  rule {
    display_name       = "vCenter Lock Down"
    scope              = [nsxt_policy_group.w01_vc.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "w01_vc"
  }
}

resource "nsxt_policy_security_policy" "w01_nsx_policy" {
  display_name = "Workload Domain 01 NSX Policy"
  description  = "Workload Domain 01 NSX Policy"
  category     = "Application"
  locked       = false
  stateful     = true
  tcp_strict   = true
  sequence_number = 11

#  rule {
#    display_name       = "NSX to SDDC Manager"
#    source_groups      = [nsxt_policy_group.w01_nsx.path]
#    destination_groups = [nsxt_policy_group.sddc_mgr.path]
#    services           = [data.nsxt_policy_service.ssh.path]
#    action             = "ALLOW"
#    scope              = [nsxt_policy_group.sddc_mgr.path,nsxt_policy_group.w01_nsx.path]
#    logged             = false
#  }

  rule {
    display_name       = "NSX Messaging"
    source_groups      = [nsxt_policy_group.w01_nsx.path,nsxt_policy_group.w01_hosts.path,nsxt_policy_group.w01_edges.path]
    destination_groups = [nsxt_policy_group.w01_nsx.path,nsxt_policy_group.w01_hosts.path,nsxt_policy_group.w01_edges.path]
    services           = [nsxt_policy_service.tcp_1234_1235.path,nsxt_policy_service.tcp_5671.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_nsx.path]
    logged             = false
  }

  rule {
    display_name       = "NSX Manager Cluster"
    source_groups      = [nsxt_policy_group.w01_nsx.path]
    destination_groups = [nsxt_policy_group.w01_nsx.path]
    services           = [nsxt_policy_service.tcp_9000.path,nsxt_policy_service.tcp_9040.path,data.nsxt_policy_service.icmp_all.path]
    action             = "ALLOW"
    scope              = [nsxt_policy_group.w01_nsx.path]
    logged             = false
  }

  rule {
    display_name       = "NSX Lock Down"
    scope              = [nsxt_policy_group.w01_nsx.path]
    action             = "ALLOW"
    logged             = true
    log_label          = "w01_nsx"
  }
}

