#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_18
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.ClientVersions.TargetEnvironments.List.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.ClientVersions.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.ClientVersions.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.DeploymentGroups.List.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.DeploymentGroups.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.DeploymentGroups.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.DeploymentGroups.Create.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.DeploymentGroups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.DeploymentGroups.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.DeploymentGroups.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.DeploymentGroups.Update.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.DeploymentGroups.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.DeploymentGroups.Delete.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.IpProfiles.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.IpProfiles.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.IpProfiles.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.IpProfiles.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.IpProfiles.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.IpProfiles.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.IpProfiles.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.IpProfiles.Update.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.IpProfiles.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.IpProfiles.Delete.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Logs.Posture.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Logs.Posture.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Networks.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Networks.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Networks.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Networks.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Networks.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Networks.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Networks.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Networks.Replace.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Networks.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Networks.Delete.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.OverrideCodes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.OverrideCodes.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.OverrideCodes.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.OverrideCodes.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Posture.Check.List.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.PhysicalDevices.List.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.PhysicalDevices.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.PhysicalDevices.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.PhysicalDevices.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Update.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.PhysicalDevices.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Delete.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.PhysicalDevices.Revoke.route", expected: 5) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.PhysicalDevices.Revoke.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Policies.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policies.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Exclude.ListAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Exclude.ListAccountIdQuery.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Exclude.ReplaceAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Exclude.ReplaceAccountIdRequest.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Exclude.DeleteAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Exclude.DeleteAccountIdQuery.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Exclude.ListAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Exclude.ListAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Exclude.ReplaceAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Exclude.ReplaceAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Exclude.DeleteAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Exclude.DeleteAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ListAccountIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ListAccountIdQuery.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ReplaceAccountIdRequest.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ReplaceAccountIdRequest.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.DeleteAccountIdQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.DeleteAccountIdQuery.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ListAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ListAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ReplaceAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.ReplaceAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.DeleteAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.FallbackDomains.DeleteAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Include.ListAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Include.ListAccountIdQuery.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Include.ReplaceAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Include.ReplaceAccountIdRequest.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Include.ListAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Include.ListAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Include.ReplaceAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Include.ReplaceAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.GetAccountId.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.GetAccountId.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.UpdateAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.UpdateAccountIdRequest.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.GetAccountIdPolicyId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.GetAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.UpdateAccountIdPolicyId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.UpdateAccountIdPolicyId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Policy.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Policy.Delete.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Integration.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Integration.List.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Integration.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Integration.Create.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Integration.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Integration.Get.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Integration.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Integration.Update.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Integration.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Integration.Delete.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Replace.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Posture.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Posture.Delete.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Registrations.Revoke.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Registrations.Revoke.Create.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Registrations.Unrevoke.Create.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Registrations.OverrideCodes.Get.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Registrations.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Registrations.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Registrations.DeleteAccountIdQuery.route", expected: 5) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Registrations.DeleteAccountIdQuery.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Registrations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Registrations.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Registrations.DeleteAccountIdRegistrationId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Registrations.DeleteAccountIdRegistrationId.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Get.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts18.Accounts.Devices.Resilience.Disconnect.Create.route)
            }
            Self.record("CloudflareContracts18.Accounts.Devices.Revoke.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Revoke.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Settings.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Settings.Replace.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Settings.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Settings.Update.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Settings.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Settings.Delete.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Unrevoke.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Unrevoke.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.List.route) }
            Self.record("CloudflareContracts18.Accounts.Devices.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Devices.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Colos.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Colos.List.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Commands.Devices.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Commands.Devices.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Commands.Quota.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Commands.Quota.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Commands.Downloads.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Commands.Downloads.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Commands.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Commands.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Commands.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Commands.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Devices.DexTests.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Devices.DexTests.List.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Devices.DexTests.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Devices.DexTests.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Devices.DexTests.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Devices.DexTests.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Devices.DexTests.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Devices.DexTests.Replace.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Devices.DexTests.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Devices.DexTests.Delete.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.Live.Get.route)
            }
            Self.record("CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts18.Accounts.Dex.Devices.FleetStatus.OverTime.Get.route)
            }
            Self.record("CloudflareContracts18.Accounts.Dex.Devices.Isps.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Devices.Isps.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.List.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.FleetStatus.Devices.List.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.FleetStatus.Live.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.FleetStatus.Live.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.FleetStatus.OverTime.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.HttpTests.Percentiles.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.HttpTests.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.HttpTests.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Notifications.Outcomes.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Notifications.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Notifications.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Notifications.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Notifications.Create.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Rules.GetAccountIdQuery.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Rules.GetAccountIdQuery.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Rules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Rules.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts18.Accounts.Dex.Rules.GetAccountIdRuleId.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Rules.GetAccountIdRuleId.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Rules.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Rules.Update.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Rules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Rules.Delete.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Tests.Overview.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Tests.Overview.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.Tests.UniqueDevices.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts18.Accounts.Dex.TracerouteTestResults.NetworkPath.Get.route)
            }
            Self.record("CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts18.Accounts.Dex.TracerouteTests.NetworkPath.Get.route)
            }
            Self.record("CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts18.Accounts.Dex.TracerouteTests.Percentiles.Get.route)
            }
            Self.record("CloudflareContracts18.Accounts.Dex.TracerouteTests.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.TracerouteTests.Get.route) }
            Self.record("CloudflareContracts18.Accounts.Dex.WarpChangeEvents.List.route", expected: 4) { Benchmark.consume(CloudflareContracts18.Accounts.Dex.WarpChangeEvents.List.route) }
        }
    }
#endif
