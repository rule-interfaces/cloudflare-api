#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_17
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Delete.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.List.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.List.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Delete.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.Deployments.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Deployments.List.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Deployments.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Deployments.Create.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Deployments.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Deployments.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Deployments.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Deployments.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Deployments.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Deployments.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.DomainAcls.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.DomainAcls.List.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.DomainAcls.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.DomainAcls.Create.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.DomainAcls.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.DomainAcls.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.DomainAcls.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.DomainAcls.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.DomainAcls.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.DomainAcls.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Policies.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Policies.List.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Policies.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Policies.Create.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Policies.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Policies.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Policies.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Policies.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Policies.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Policies.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.PolicySets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.PolicySets.List.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.PolicySets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.PolicySets.Create.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.PolicySets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.PolicySets.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.PolicySets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.PolicySets.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.PolicySets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.PolicySets.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoMetadata.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoMetadata.List.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoMetadata.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoMetadata.Create.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoMetadata.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoMetadata.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoMetadata.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoMetadata.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoMetadata.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoMetadata.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoModules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoModules.List.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoModules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoModules.Create.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoModules.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoModules.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoModules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoModules.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.RegoModules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.RegoModules.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Replace.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Delete.route)
            }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.List.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.List.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Create.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.TenantStructures.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.TenantStructures.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Workloads.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Workloads.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts17.Accounts.Cws.Workloads.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Workloads.Create.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Workloads.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Workloads.Get.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Workloads.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Workloads.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.Cws.Workloads.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.Cws.Workloads.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.D1.Database.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.List.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Create.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Get.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Update.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Delete.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Export.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Export.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Import.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Import.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Query.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Query.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Raw.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Raw.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Database.Undelete.route", expected: 4) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Database.Undelete.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Insights.Databases.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Insights.Databases.List.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Insights.Queries.List.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Insights.Queries.List.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Insights.Recommendations.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.D1.Insights.Recommendations.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.D1.Insights.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Insights.Settings.Get.route) }
            Self.record("CloudflareContracts17.Accounts.D1.Insights.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts17.Accounts.D1.Insights.Settings.Replace.route) }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Content.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Content.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Replace.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Delete.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.ResetFindingSeverity.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.ResetFindingSeverity.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.TuneFindingSeverity.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.TuneFindingSeverity.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.List.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Replace.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Delete.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.List.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Create.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Get.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Replace.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Delete.route)
            }
            Self.record("CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.EvaluateWebhookId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.EvaluateWebhookId.route)
            }
        }
    }
#endif
