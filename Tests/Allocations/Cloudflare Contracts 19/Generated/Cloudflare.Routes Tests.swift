#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_19
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.List.route)
            }
            Self.record("CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Create.route)
            }
            Self.record("CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Get.route)
            }
            Self.record("CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Replace.route)
            }
            Self.record("CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Diagnostics.EndpointHealthchecks.Delete.route)
            }
            Self.record("CloudflareContracts19.Accounts.Diagnostics.Traceroute.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Diagnostics.Traceroute.Create.route) }
            Self.record("CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.List.route)
            }
            Self.record("CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Create.route)
            }
            Self.record("CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Get.route)
            }
            Self.record("CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Update.route)
            }
            Self.record("CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Dls.RegionalServices.PrefixBindings.Delete.route)
            }
            Self.record("CloudflareContracts19.Accounts.Dls.Regions.List.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Dls.Regions.List.route) }
            Self.record("CloudflareContracts19.Accounts.Dls.Regions.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Dls.Regions.Get.route) }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Bytime.Get.route)
            }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.DnsAnalytics.Report.Get.route)
            }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Get.route) }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.ReverseDns.Update.route) }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.List.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.List.route) }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.Create.route) }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.Get.route) }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.Update.route) }
            Self.record("CloudflareContracts19.Accounts.DnsFirewall.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsFirewall.Delete.route) }
            Self.record("CloudflareContracts19.Accounts.DnsRecords.Usage.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsRecords.Usage.Get.route) }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.NameserverSets.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.NameserverSets.List.route)
            }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Create.route)
            }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Get.route) }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Update.route)
            }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.NameserverSets.Delete.route)
            }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.Views.List.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.Views.List.route) }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.Views.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.Views.Create.route) }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.Views.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.Views.Get.route) }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.Views.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.Views.Update.route) }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.Views.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.Views.Delete.route) }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.Get.route) }
            Self.record("CloudflareContracts19.Accounts.DnsSettings.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.DnsSettings.Update.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Routing.Addresses.List.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Routing.Addresses.List.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Routing.Addresses.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Routing.Addresses.Create.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Routing.Addresses.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Routing.Addresses.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Routing.Addresses.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Routing.Addresses.Update.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Routing.Addresses.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Routing.Addresses.Delete.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Routing.Rules.Plan.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Email.Routing.Rules.Plan.Create.route)
            }
            Self.record("CloudflareContracts19.Accounts.Email.Routing.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Routing.Rules.List.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Limits.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Limits.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Messages.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Messages.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Reputation.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Reputation.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Send.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Send.Create.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.SendRaw.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.SendRaw.Create.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Create.route)
            }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Suppressions.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Suppressions.List.route)
            }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Suppressions.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Suppressions.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Suppressions.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Update.route)
            }
            Self.record("CloudflareContracts19.Accounts.Email.Sending.Suppressions.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Email.Sending.Suppressions.Delete.route)
            }
            Self.record("CloudflareContracts19.Accounts.Entitlements.List.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Entitlements.List.route) }
            Self.record("CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Get.route)
            }
            Self.record("CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Replace.route)
            }
            Self.record("CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Delete.route)
            }
            Self.record("CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Get.route)
            }
            Self.record("CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.List.route)
            }
            Self.record("CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Create.route)
            }
            Self.record("CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Get.route)
            }
            Self.record("CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Update.route)
            }
            Self.record("CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Delete.route)
            }
            Self.record("CloudflareContracts19.Accounts.FieldExtractors.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.FieldExtractors.Get.route) }
            Self.record("CloudflareContracts19.Accounts.FieldExtractors.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.FieldExtractors.Replace.route) }
            Self.record("CloudflareContracts19.Accounts.FieldExtractors.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.FieldExtractors.Delete.route) }
            Self.record("CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.List.route)
            }
            Self.record("CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Create.route)
            }
            Self.record("CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Update.route)
            }
            Self.record("CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Delete.route)
            }
            Self.record("CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Get.route)
            }
            Self.record("CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Replace.route)
            }
            Self.record("CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Delete.route)
            }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Create.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Changelog.List.route)
            }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Flags.List.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Flags.List.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Flags.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Create.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Flags.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Flags.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Replace.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Flags.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Update.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Flags.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Flags.Delete.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Create.route)
            }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Update.route)
            }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.List.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.List.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Create.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Get.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Replace.route) }
            Self.record("CloudflareContracts19.Accounts.Flagship.Apps.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts19.Accounts.Flagship.Apps.Delete.route) }
        }
    }
#endif
