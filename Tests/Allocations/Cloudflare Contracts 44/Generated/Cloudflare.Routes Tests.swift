#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_44
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts44.User.Analytics.Dashboard.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Analytics.Dashboard.List.route) }
            Self.record("CloudflareContracts44.User.Argo.CountZonesEnabled.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.Argo.CountZonesEnabled.Get.route) }
            Self.record("CloudflareContracts44.User.AuditLogs.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.AuditLogs.Get.route) }
            Self.record("CloudflareContracts44.User.Billing.History.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Billing.History.List.route) }
            Self.record("CloudflareContracts44.User.Billing.Profile.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Billing.Profile.Get.route) }
            Self.record("CloudflareContracts44.User.CommunicationPreferences.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.CommunicationPreferences.Get.route) }
            Self.record("CloudflareContracts44.User.CommunicationPreferences.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.CommunicationPreferences.Replace.route) }
            Self.record("CloudflareContracts44.User.Firewall.AccessRules.Rules.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Firewall.AccessRules.Rules.List.route) }
            Self.record("CloudflareContracts44.User.Firewall.AccessRules.Rules.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Firewall.AccessRules.Rules.Create.route) }
            Self.record("CloudflareContracts44.User.Firewall.AccessRules.Rules.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Firewall.AccessRules.Rules.Get.route) }
            Self.record("CloudflareContracts44.User.Firewall.AccessRules.Rules.Update.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Firewall.AccessRules.Rules.Update.route) }
            Self.record("CloudflareContracts44.User.Firewall.AccessRules.Rules.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Firewall.AccessRules.Rules.Delete.route) }
            Self.record("CloudflareContracts44.User.Invites.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Invites.List.route) }
            Self.record("CloudflareContracts44.User.Invites.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Invites.Get.route) }
            Self.record("CloudflareContracts44.User.Invites.Update.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Invites.Update.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Monitors.References.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Monitors.References.List.route)
            }
            Self.record("CloudflareContracts44.User.LoadBalancers.Monitors.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Monitors.List.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Monitors.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Monitors.Create.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Monitors.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Monitors.Get.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Monitors.Replace.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Monitors.Replace.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Monitors.Update.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Monitors.Update.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Monitors.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Monitors.Delete.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Monitors.Preview.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Monitors.Preview.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.Health.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.Health.Get.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.References.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.References.List.route)
            }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.List.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.Create.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.UpdateQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.UpdateQuery.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.Get.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.Replace.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.Replace.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.UpdatePoolId.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.UpdatePoolId.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.Delete.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Pools.Preview.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Pools.Preview.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Preview.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Preview.Get.route) }
            Self.record("CloudflareContracts44.User.LoadBalancers.Regions.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.LoadBalancers.Regions.Get.route) }
            Self.record("CloudflareContracts44.User.LoadBalancingAnalytics.Events.List.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.LoadBalancingAnalytics.Events.List.route) }
            Self.record("CloudflareContracts44.User.Memberships.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Memberships.Get.route) }
            Self.record("CloudflareContracts44.User.Organizations.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Organizations.List.route) }
            Self.record("CloudflareContracts44.User.Organizations.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Organizations.Get.route) }
            Self.record("CloudflareContracts44.User.Organizations.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Organizations.Delete.route) }
            Self.record("CloudflareContracts44.User.SpectrumAnalytics.Zones.Report.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts44.User.SpectrumAnalytics.Zones.Report.List.route)
            }
            Self.record("CloudflareContracts44.User.Subscriptions.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Subscriptions.List.route) }
            Self.record("CloudflareContracts44.User.Subscriptions.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Subscriptions.Create.route) }
            Self.record("CloudflareContracts44.User.Subscriptions.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Subscriptions.Get.route) }
            Self.record("CloudflareContracts44.User.Subscriptions.Replace.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Subscriptions.Replace.route) }
            Self.record("CloudflareContracts44.User.Subscriptions.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Subscriptions.Delete.route) }
            Self.record("CloudflareContracts44.User.Tenants.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Tenants.List.route) }
            Self.record("CloudflareContracts44.User.Tokens.PermissionGroups.List.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.Tokens.PermissionGroups.List.route) }
            Self.record("CloudflareContracts44.User.Tokens.Verify.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Tokens.Verify.Get.route) }
            Self.record("CloudflareContracts44.User.Tokens.Value.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.Tokens.Value.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts44.User.Tokens.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Tokens.List.route) }
            Self.record("CloudflareContracts44.User.Tokens.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Tokens.Create.route) }
            Self.record("CloudflareContracts44.User.Tokens.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts44.User.Tokens.Get.route) }
            Self.record("CloudflareContracts44.User.Tokens.Replace.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Tokens.Replace.route) }
            Self.record("CloudflareContracts44.User.Tokens.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Tokens.Delete.route) }
            Self.record("CloudflareContracts44.User.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Get.route) }
            Self.record("CloudflareContracts44.User.Update.route", expected: 2) { Benchmark.consume(CloudflareContracts44.User.Update.route) }
            Self.record("CloudflareContracts44.Versions.Calendar.List.route", expected: 2) { Benchmark.consume(CloudflareContracts44.Versions.Calendar.List.route) }
            Self.record("CloudflareContracts44.Workers.Builds.DeployHooks.Update.route", expected: 2) { Benchmark.consume(CloudflareContracts44.Workers.Builds.DeployHooks.Update.route) }
            Self.record("CloudflareContracts44.Access.Apps.Ca.List.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Apps.Ca.List.route) }
            Self.record("CloudflareContracts44.Access.Apps.Ca.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Ca.Get.route) }
            Self.record("CloudflareContracts44.Access.Apps.Ca.Create.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Ca.Create.route) }
            Self.record("CloudflareContracts44.Access.Apps.Ca.Delete.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Ca.Delete.route) }
            Self.record("CloudflareContracts44.Access.Apps.Policies.List.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Policies.List.route) }
            Self.record("CloudflareContracts44.Access.Apps.Policies.Create.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Policies.Create.route) }
            Self.record("CloudflareContracts44.Access.Apps.Policies.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Policies.Get.route) }
            Self.record("CloudflareContracts44.Access.Apps.Policies.Replace.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Policies.Replace.route) }
            Self.record("CloudflareContracts44.Access.Apps.Policies.Delete.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Policies.Delete.route) }
            Self.record("CloudflareContracts44.Access.Apps.Settings.Replace.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Settings.Replace.route) }
            Self.record("CloudflareContracts44.Access.Apps.Settings.Update.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.Settings.Update.route) }
            Self.record("CloudflareContracts44.Access.Apps.UserPolicyChecks.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.UserPolicyChecks.Get.route) }
            Self.record("CloudflareContracts44.Access.Apps.List.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Apps.List.route) }
            Self.record("CloudflareContracts44.Access.Apps.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Apps.Create.route) }
            Self.record("CloudflareContracts44.Access.Apps.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Apps.Get.route) }
            Self.record("CloudflareContracts44.Access.Apps.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Apps.Replace.route) }
            Self.record("CloudflareContracts44.Access.Apps.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Apps.Delete.route) }
            Self.record("CloudflareContracts44.Access.Apps.RevokeTokens.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.Apps.RevokeTokens.route) }
            Self.record("CloudflareContracts44.Access.Certificates.Settings.List.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Certificates.Settings.List.route) }
            Self.record("CloudflareContracts44.Access.Certificates.Settings.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Certificates.Settings.Replace.route) }
            Self.record("CloudflareContracts44.Access.Certificates.List.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Certificates.List.route) }
            Self.record("CloudflareContracts44.Access.Certificates.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Certificates.Create.route) }
            Self.record("CloudflareContracts44.Access.Certificates.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Certificates.Get.route) }
            Self.record("CloudflareContracts44.Access.Certificates.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Certificates.Replace.route) }
            Self.record("CloudflareContracts44.Access.Certificates.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Certificates.Delete.route) }
            Self.record("CloudflareContracts44.Access.Groups.List.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Groups.List.route) }
            Self.record("CloudflareContracts44.Access.Groups.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Groups.Create.route) }
            Self.record("CloudflareContracts44.Access.Groups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Groups.Get.route) }
            Self.record("CloudflareContracts44.Access.Groups.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Groups.Replace.route) }
            Self.record("CloudflareContracts44.Access.Groups.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Groups.Delete.route) }
            Self.record("CloudflareContracts44.Access.IdentityProviders.List.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.IdentityProviders.List.route) }
            Self.record("CloudflareContracts44.Access.IdentityProviders.Create.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.IdentityProviders.Create.route) }
            Self.record("CloudflareContracts44.Access.IdentityProviders.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.IdentityProviders.Get.route) }
            Self.record("CloudflareContracts44.Access.IdentityProviders.Replace.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.IdentityProviders.Replace.route) }
            Self.record("CloudflareContracts44.Access.IdentityProviders.Delete.route", expected: 5) { Benchmark.consume(CloudflareContracts44.Access.IdentityProviders.Delete.route) }
            Self.record("CloudflareContracts44.Access.Organizations.RevokeUser.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Organizations.RevokeUser.Create.route) }
            Self.record("CloudflareContracts44.Access.Organizations.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Organizations.Get.route) }
            Self.record("CloudflareContracts44.Access.Organizations.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Organizations.Create.route) }
            Self.record("CloudflareContracts44.Access.Organizations.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Organizations.Replace.route) }
            Self.record("CloudflareContracts44.Access.Organizations.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.Organizations.Update.route) }
            Self.record("CloudflareContracts44.Access.ServiceTokens.List.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.ServiceTokens.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts44.Access.ServiceTokens.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.ServiceTokens.Create.route) }
            Self.record("CloudflareContracts44.Access.ServiceTokens.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.ServiceTokens.Get.route) }
            Self.record("CloudflareContracts44.Access.ServiceTokens.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.ServiceTokens.Replace.route) }
            Self.record("CloudflareContracts44.Access.ServiceTokens.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts44.Access.ServiceTokens.Delete.route) }
        }
    }
#endif
