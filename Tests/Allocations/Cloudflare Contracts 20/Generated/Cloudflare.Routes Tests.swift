#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_20
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts20.Accounts.Gateway.AppTypes.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.AppTypes.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Replace.route)
            }
            Self.record("CloudflareContracts20.Accounts.Gateway.AuditSshSettings.RotateSeed.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts20.Accounts.Gateway.AuditSshSettings.RotateSeed.Create.route)
            }
            Self.record("CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Replace.route)
            }
            Self.record("CloudflareContracts20.Accounts.Gateway.Categories.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Categories.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Certificates.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Certificates.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Certificates.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Certificates.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Certificates.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Certificates.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Certificates.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Certificates.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Certificates.Activate.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Certificates.Activate.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Certificates.Deactivate.route", expected: 4) {
                Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Certificates.Deactivate.route)
            }
            Self.record("CloudflareContracts20.Accounts.Gateway.Configuration.CustomCertificate.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Configuration.CustomCertificate.Get.route)
            }
            Self.record("CloudflareContracts20.Accounts.Gateway.Configuration.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Configuration.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Configuration.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Configuration.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Configuration.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Configuration.Update.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.DnsDestinationIps.List.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.DnsDestinationIps.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.EgressCidrPairs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.EgressCidrPairs.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Lists.Upload.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Lists.Upload.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Lists.Items.List.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Lists.Items.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Lists.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Lists.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Lists.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Lists.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Lists.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Lists.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Lists.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Lists.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Lists.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Lists.Update.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Lists.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Lists.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Locations.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Locations.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Locations.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Locations.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Locations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Locations.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Locations.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Locations.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Locations.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Locations.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Logging.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Logging.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Logging.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Logging.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Operations.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Operations.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Operations.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Operations.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Pacfiles.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Pacfiles.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Pacfiles.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Pacfiles.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Pacfiles.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Pacfiles.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Pacfiles.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Pacfiles.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Pacfiles.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Pacfiles.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Profiles.References.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Profiles.References.Get.route)
            }
            Self.record("CloudflareContracts20.Accounts.Gateway.Profiles.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Profiles.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Profiles.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Profiles.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Profiles.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Profiles.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Profiles.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Profiles.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Profiles.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Profiles.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Update.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.ProxyEndpoints.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.Tenant.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.Tenant.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.List.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.UpdateAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.UpdateAccountIdRequest.route)
            }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.UpdateAccountIdRuleId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.UpdateAccountIdRuleId.route)
            }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Rules.ResetExpiration.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Rules.ResetExpiration.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Gateway.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Gateway.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.Configs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.Configs.List.route) }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.Configs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.Configs.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.Configs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.Configs.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.Configs.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.Configs.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.Configs.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.Configs.Update.route) }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.Configs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.Configs.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.Configs.Restart.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.Configs.Restart.route) }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.IntegrationsOperations.PlanetScale.CreateDatabaseSignature.Create.route)
            }
            Self.record("CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Hyperdrive.Mtls.Bind.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.PermissionGroups.List.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.PermissionGroups.List.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.PermissionGroups.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.PermissionGroups.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.ResourceGroups.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.ResourceGroups.List.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.ResourceGroups.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.ResourceGroups.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.ResourceGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.ResourceGroups.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.ResourceGroups.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.ResourceGroups.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.ResourceGroups.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.ResourceGroups.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Members.List.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Members.List.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Members.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Members.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Members.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Members.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Delete.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.List.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.List.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Create.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Get.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Replace.route) }
            Self.record("CloudflareContracts20.Accounts.Iam.UserGroups.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts20.Accounts.Iam.UserGroups.Delete.route) }
        }
    }
#endif
