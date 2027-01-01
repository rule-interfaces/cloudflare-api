#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_7
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts7.Accounts.EmailSecurity.Submissions.List.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.EmailSecurity.Submissions.List.route) }
            Self.record("CloudflareContracts7.Accounts.EmailSecurity.Submissions.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.EmailSecurity.Submissions.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.List.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.DeleteAccountId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.DeleteAccountId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.Update.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.DeleteAccountIdRuleId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection.Configs.DnsProtection.Rules.DeleteAccountIdRuleId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.List.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.DeleteAccountId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.DeleteAccountId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.Update.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.DeleteAccountIdPrefixId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Allowlist.DeleteAccountIdPrefixId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Bulk.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Bulk.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.List.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.DeleteAccountId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.DeleteAccountId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.Update.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.DeleteAccountIdPrefixId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.Prefixes.DeleteAccountIdPrefixId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.List.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.DeleteAccountId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.DeleteAccountId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.Update.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.DeleteAccountIdFilterId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Filters.DeleteAccountIdFilterId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.List.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.DeleteAccountId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.DeleteAccountId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.Update.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.DeleteAccountIdRuleId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.SynProtection.Rules.DeleteAccountIdRuleId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.List.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.DeleteAccountId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.DeleteAccountId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.Update.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.DeleteAccountIdFilterId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Filters.DeleteAccountIdFilterId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.List.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.DeleteAccountId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.DeleteAccountId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.Update.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.DeleteAccountIdRuleId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpFlowProtection.Rules.DeleteAccountIdRuleId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs.TcpProtectionStatus.Update.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Apps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Apps.List.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Apps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Apps.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Apps.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Apps.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts7.Accounts.Magic.Apps.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Apps.Update.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Apps.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Apps.Delete.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.List.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.List.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Get.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Replace.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Delete.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Bgp.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Bgp.Settings.Get.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Bgp.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Bgp.Settings.Replace.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.List.route", expected: 4) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.List.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Get.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Delete.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.List.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.List.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.Get.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.Update.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Cf1Sites.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Cf1Sites.Delete.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.CfInterconnects.GetAccountIdHeaders.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.CfInterconnects.GetAccountIdHeaders.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.CfInterconnects.ReplaceAccountIdHeaders.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.CfInterconnects.ReplaceAccountIdHeaders.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.CfInterconnects.GetAccountIdCfInterconnectId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.CfInterconnects.GetAccountIdCfInterconnectId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.CfInterconnects.ReplaceAccountIdCfInterconnectId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.CfInterconnects.ReplaceAccountIdCfInterconnectId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.List.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.Create.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Latest.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Latest.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.GetAccountIdConnectorIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.GetAccountIdConnectorIdQuery.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.GetAccountIdConnectorIdEvent.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.GetAccountIdConnectorIdEvent.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Latest.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Latest.Get.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.GetAccountIdConnectorIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.GetAccountIdConnectorIdQuery.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.GetAccountIdConnectorIdSnapshotT.route", expected: 5) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.GetAccountIdConnectorIdSnapshotT.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.List.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.List.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Get.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Replace.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Update.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.Connectors.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.Connectors.Delete.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.GreTunnels.GetAccountIdHeaders.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.GreTunnels.GetAccountIdHeaders.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.GreTunnels.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.GreTunnels.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.GreTunnels.ReplaceAccountIdHeaders.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.GreTunnels.ReplaceAccountIdHeaders.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.GreTunnels.GetAccountIdGreTunnelId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.GreTunnels.GetAccountIdGreTunnelId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.GreTunnels.ReplaceAccountIdGreTunnelId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.GreTunnels.ReplaceAccountIdGreTunnelId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.GreTunnels.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.GreTunnels.Delete.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Psk.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.IpsecTunnels.GetAccountIdHeaders.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.IpsecTunnels.GetAccountIdHeaders.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.IpsecTunnels.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.IpsecTunnels.ReplaceAccountIdHeaders.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.IpsecTunnels.ReplaceAccountIdHeaders.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.IpsecTunnels.GetAccountIdIpsecTunnelId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.IpsecTunnels.GetAccountIdIpsecTunnelId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.IpsecTunnels.ReplaceAccountIdIpsecTunnelId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.IpsecTunnels.ReplaceAccountIdIpsecTunnelId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.IpsecTunnels.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.IpsecTunnels.Delete.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.IpsecTunnels.PskGenerate.route", expected: 4) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.IpsecTunnels.PskGenerate.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts7.Accounts.Magic.RedundancyGroups.GetAccountId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.RedundancyGroups.GetAccountId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.RedundancyGroups.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.RedundancyGroups.Create.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.RedundancyGroups.GetAccountIdRedundancyGroupId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts7.Accounts.Magic.RedundancyGroups.GetAccountIdRedundancyGroupId.route)
            }
            Self.record("CloudflareContracts7.Accounts.Magic.RedundancyGroups.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.RedundancyGroups.Replace.route) }
            Self.record("CloudflareContracts7.Accounts.Magic.RedundancyGroups.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts7.Accounts.Magic.RedundancyGroups.Delete.route) }
        }
    }
#endif
