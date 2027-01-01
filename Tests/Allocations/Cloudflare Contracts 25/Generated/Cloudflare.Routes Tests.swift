#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_25
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts25.Accounts.Profile.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.Profile.Get.route) }
            Self.record("CloudflareContracts25.Accounts.Profile.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.Profile.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Consumers.List.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Consumers.List.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Consumers.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Consumers.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Consumers.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Consumers.Get.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Consumers.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Consumers.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Consumers.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Consumers.Delete.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Ack.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Ack.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Batch.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Batch.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Extend.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Extend.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Peek.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Peek.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Create.route)
            }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Preview.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Preview.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Pull.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Pull.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Purge.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Purge.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Messages.Run.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Messages.Run.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Metrics.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Metrics.Get.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Metrics.GetStream.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Metrics.GetStream.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Purge.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Purge.Get.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Purge.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Purge.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.List.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.List.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Create.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Get.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Update.route) }
            Self.record("CloudflareContracts25.Accounts.Queues.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.Queues.Delete.route) }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Credential.Status.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Credential.Status.Get.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Credential.Run.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Credential.Run.route) }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Get.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Create.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Get.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Create.route", expected: 6) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Create.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Queue.route", expected: 3) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Queue.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Get.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceQuery.route", expected: 5) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceQuery.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceTableName.route", expected: 5) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.GetAccountIdBucketNameNamespaceTableName.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Namespaces.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Namespaces.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.GetAccountId.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.GetAccountId.route) }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.GetAccountIdBucketName.route", expected: 3) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.GetAccountIdBucketName.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Delete.route) }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Disable.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Disable.route) }
            Self.record("CloudflareContracts25.Accounts.R2Catalog.Enable.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2Catalog.Enable.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Cors.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Cors.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Cors.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Cors.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Cors.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Cors.Delete.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Create.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Delete.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.GetAccountIdBucketNameHeaders.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.GetAccountIdBucketNameHeaders.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.GetAccountIdBucketNameDomain.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.GetAccountIdBucketNameDomain.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Replace.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Delete.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Replace.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Jobs.GetAccountIdBucketNameQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Jobs.GetAccountIdBucketNameQuery.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Jobs.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Create.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Jobs.GetAccountIdBucketNameJobId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Jobs.GetAccountIdBucketNameJobId.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Replace.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Lock.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Lock.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Lock.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Lock.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Lock.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Lock.Delete.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Objects.List.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Objects.List.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Objects.DeleteAccountIdBucketNameQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Objects.DeleteAccountIdBucketNameQuery.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Objects.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Objects.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Objects.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Objects.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Objects.DeleteAccountIdBucketNameObjectKey.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Objects.DeleteAccountIdBucketNameObjectKey.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Sippy.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Sippy.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Sippy.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Sippy.Delete.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.GetAccountIdQuery.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.GetAccountIdQuery.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Create.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.GetAccountIdBucketName.route", expected: 3) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.GetAccountIdBucketName.route)
            }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Replace.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Update.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Buckets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Buckets.Delete.route) }
            Self.record("CloudflareContracts25.Accounts.R2.Metrics.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts25.Accounts.R2.Metrics.Get.route) }
            Self.record("CloudflareContracts25.Accounts.R2.TempAccessCredentials.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts25.Accounts.R2.TempAccessCredentials.Create.route)
            }
            Self.record("CloudflareContracts25.Accounts.Receipts.Pdf.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts25.Accounts.Receipts.Pdf.Get.route) }
        }
    }
#endif
