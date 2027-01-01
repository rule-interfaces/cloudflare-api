#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_21
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts21.Accounts.Images.V1.Config.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Config.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Config.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Config.Update.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.DirectUpload.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.DirectUpload.Create.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Keys.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Keys.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Keys.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Keys.Replace.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Keys.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Keys.Delete.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Stats.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Stats.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Variants.Flat.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Variants.Flat.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Variants.GetAccountId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Variants.GetAccountId.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Variants.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Variants.Create.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Variants.GetAccountIdVariantId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Variants.GetAccountIdVariantId.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Variants.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Variants.Update.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Variants.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Variants.Delete.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Blob.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Blob.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.List.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Create.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Update.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V1.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V1.Delete.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V2.DirectUpload.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.DirectUpload.Create.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Metadata.Keys.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Metadata.Keys.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Abort.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Abort.Update.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Start.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Start.Update.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Lifecycle.Get.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs.Get.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Create.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.GetAccountIdMigrationId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.GetAccountIdMigrationId.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Delete.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Create.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Connectivity.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Connectivity.Get.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Create.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.GetAccountIdSourceId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.GetAccountIdSourceId.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Update.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Delete.route)
            }
            Self.record("CloudflareContracts21.Accounts.Images.V2.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Images.V2.List.route) }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Replace.route)
            }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Delete.route)
            }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete.Create.route)
            }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Create.route)
            }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.List.route) }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.Create.route) }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.Replace.route) }
            Self.record("CloudflareContracts21.Accounts.Infrastructure.Targets.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Infrastructure.Targets.Delete.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Asn.Subnets.List.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Asn.Subnets.List.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Asn.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Asn.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.List.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.List.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity.List.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue.List.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Dismiss.Replace.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Get.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.Dns.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Dns.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Domain.Bulk.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Domain.Bulk.List.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Domain.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Domain.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.DomainHistory.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.DomainHistory.List.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Add.Replace.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.CreateProvider.Replace.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.Remove.Replace.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.View.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Permissions.View.List.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Data.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Data.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Download.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Download.Get.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Snapshot.Replace.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Uploads.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Uploads.Get.route)
            }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.List.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Create.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.IndicatorFeeds.Replace.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Ip.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Ip.List.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.IpLists.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.IpLists.List.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Miscategorization.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Miscategorization.Create.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Sinkholes.Ingresses.List.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Sinkholes.Ingresses.List.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Sinkholes.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Sinkholes.List.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Sinkholes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Sinkholes.Create.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Sinkholes.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Sinkholes.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Sinkholes.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Sinkholes.Replace.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Sinkholes.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Sinkholes.Delete.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Url.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Url.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Intel.Whois.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Intel.Whois.Get.route) }
            Self.record("CloudflareContracts21.Accounts.Invoices.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.Invoices.Update.route) }
            Self.record("CloudflareContracts21.Accounts.K2.Streams.Subscriptions.List.route", expected: 4) { Benchmark.consume(CloudflareContracts21.Accounts.K2.Streams.Subscriptions.List.route) }
            Self.record("CloudflareContracts21.Accounts.K2.Streams.List.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.K2.Streams.List.route) }
            Self.record("CloudflareContracts21.Accounts.K2.Streams.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.K2.Streams.Create.route) }
            Self.record("CloudflareContracts21.Accounts.K2.Streams.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.K2.Streams.Get.route) }
            Self.record("CloudflareContracts21.Accounts.K2.Streams.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.K2.Streams.Update.route) }
            Self.record("CloudflareContracts21.Accounts.K2.Streams.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts21.Accounts.K2.Streams.Delete.route) }
        }
    }
#endif
