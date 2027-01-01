#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_13
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.AvailableAlerts.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.AvailableAlerts.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Eligible.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Eligible.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Connect.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Connect.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Connect.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Connect.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.List.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Pagerduty.Delete.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.List.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Replace.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Destinations.Webhooks.Delete.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.History.List.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.History.List.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Policies.Email.Unsubscribe.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Policies.List.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Policies.List.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Policies.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Policies.Create.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Policies.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Policies.Get.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Policies.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Policies.Replace.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Policies.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Policies.Delete.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Policies.Test.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Policies.Test.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Silences.List.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Silences.List.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Silences.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Silences.Create.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Silences.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Silences.Replace.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Silences.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Silences.Get.route) }
            Self.record("CloudflareContracts13.Accounts.Alerting.V3.Silences.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Alerting.V3.Silences.Delete.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.ContentFindings.TopN.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Summary.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Query.DataSecurity.Findings.Timeseries.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.Analytics.Query.Summary.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Query.Summary.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Query.Timeseries.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Query.Timeseries.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Query.TopN.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Query.TopN.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Sql.Introspection.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Sql.Introspection.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Analytics.Sql.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Sql.Get.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Sql.GetStream.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Sql.GetStream.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Sql.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Sql.Create.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Sql.CreateStream.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Sql.CreateStream.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Sql.CreateText.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Sql.CreateText.route) }
            Self.record("CloudflareContracts13.Accounts.Analytics.Sql.CreateTextStream.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Analytics.Sql.CreateTextStream.route) }
            Self.record("CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Get.route) }
            Self.record("CloudflareContracts13.Accounts.AnalyticsEngine.Sql.GetStream.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.AnalyticsEngine.Sql.GetStream.route) }
            Self.record("CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.AnalyticsEngine.Sql.Create.route) }
            Self.record("CloudflareContracts13.Accounts.AnalyticsEngine.Sql.CreateStream.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.AnalyticsEngine.Sql.CreateStream.route)
            }
            Self.record("CloudflareContracts13.Accounts.Argo.CountZonesEnabled.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Argo.CountZonesEnabled.Get.route) }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Blob.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Commit.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.File.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Log.List.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Raw.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Refs.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tokens.List.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Tree.List.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.List.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Get.route) }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Delete.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Fork.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Fork.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Import.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.Import.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.ShallowFork.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Repos.ShallowFork.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Tokens.Delete.route)
            }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.List.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.List.route) }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Create.route) }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Get.route) }
            Self.record("CloudflareContracts13.Accounts.Artifacts.Namespaces.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Artifacts.Namespaces.Delete.route) }
            Self.record("CloudflareContracts13.Accounts.AuditLogs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.AuditLogs.Get.route) }
            Self.record("CloudflareContracts13.Accounts.Autorag.Rags.Files.List.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Autorag.Rags.Files.List.route) }
            Self.record("CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs.List.route", expected: 5) { Benchmark.consume(CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs.List.route) }
            Self.record("CloudflareContracts13.Accounts.Autorag.Rags.Jobs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Autorag.Rags.Jobs.List.route) }
            Self.record("CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Get.route) }
            Self.record("CloudflareContracts13.Accounts.Autorag.Rags.Sync.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Autorag.Rags.Sync.Update.route) }
            Self.record("CloudflareContracts13.Accounts.Autorag.Rags.AiSearch.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Autorag.Rags.AiSearch.route) }
            Self.record("CloudflareContracts13.Accounts.Autorag.Rags.Search.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.Autorag.Rags.Search.route) }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Credential.Status.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Credential.Status.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Credential.Run.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Credential.Run.route) }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.MaintenanceConfigs.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.MaintenanceConfigs.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.MaintenanceConfigs.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.MaintenanceConfigs.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Create.route", expected: 6) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Create.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Queue.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceConfigs.Queue.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.MaintenanceRuns.Get.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceQuery.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceQuery.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceTableName.route", expected: 5) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceTableName.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Namespaces.Get.route) }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.GetAccountId.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.GetAccountId.route) }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.GetAccountIdBucketName.route", expected: 3) {
                Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.GetAccountIdBucketName.route)
            }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Delete.route) }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Disable.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Disable.route) }
            Self.record("CloudflareContracts13.Accounts.BasinCatalog.Enable.route", expected: 4) { Benchmark.consume(CloudflareContracts13.Accounts.BasinCatalog.Enable.route) }
            Self.record("CloudflareContracts13.Accounts.BillableUsage.Info.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.BillableUsage.Info.Get.route) }
            Self.record("CloudflareContracts13.Accounts.BillableUsage.List.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.BillableUsage.List.route) }
            Self.record("CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts13.Accounts.Billable.Usage.BillableMetrics.List.route)
            }
            Self.record("CloudflareContracts13.Accounts.Billable.Usage.List.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Billable.Usage.List.route) }
            Self.record("CloudflareContracts13.Accounts.Billable.Usage.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts13.Accounts.Billable.Usage.Create.route) }
        }
    }
#endif
