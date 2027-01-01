#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_29
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.Ip.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.Ip.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.Network.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.Network.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.Network.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.Network.Update.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.Network.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.Network.Delete.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.List.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.List.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.Update.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.Routes.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.Routes.Delete.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.List.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.List.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Update.route) }
            Self.record("CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Delete.route) }
            Self.record("CloudflareContracts29.Accounts.Tokens.PermissionGroups.List.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Tokens.PermissionGroups.List.route) }
            Self.record("CloudflareContracts29.Accounts.Tokens.Verify.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Tokens.Verify.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Tokens.Value.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Tokens.Value.Replace.route) }
            Self.record("CloudflareContracts29.Accounts.Tokens.List.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Tokens.List.route) }
            Self.record("CloudflareContracts29.Accounts.Tokens.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Tokens.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Tokens.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Tokens.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Tokens.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Tokens.Replace.route) }
            Self.record("CloudflareContracts29.Accounts.Tokens.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Tokens.Delete.route) }
            Self.record("CloudflareContracts29.Accounts.Triggers.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Triggers.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Triggers.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Triggers.Replace.route) }
            Self.record("CloudflareContracts29.Accounts.Triggers.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Triggers.Update.route) }
            Self.record("CloudflareContracts29.Accounts.Triggers.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Triggers.Delete.route) }
            Self.record("CloudflareContracts29.Accounts.Tunnels.List.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Tunnels.List.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.Response.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.Response.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.Scan.Har.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.Scan.Screenshot.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.Scan.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.Scan.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.Scan.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.Scan.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.Scan.GetAccountIdScanId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.Scan.GetAccountIdScanId.route)
            }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.V2.Bulk.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.V2.Dom.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.V2.Dom.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.V2.Har.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.V2.Har.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.V2.Responses.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.V2.Responses.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.V2.Result.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.V2.Result.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.V2.Scan.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.V2.Search.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.V2.Search.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Urlscanner.V2.Screenshots.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.List.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.List.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.Replace.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.Delete.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.DeleteByIds.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.DeleteByIds.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.GetByIds.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.GetByIds.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.Insert.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.Insert.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.Query.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.Query.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts29.Accounts.Vectorize.Indexes.Upsert.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.Indexes.Upsert.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Info.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.List.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Create.Create.route)
            }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.Delete.Create.route)
            }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Get.route)
            }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.ListAccountId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.ListAccountId.route)
            }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Create.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Get.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Delete.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.DeleteByIds.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.DeleteByIds.route)
            }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.GetByIds.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.GetByIds.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Insert.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Insert.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Query.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Query.route) }
            Self.record("CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Upsert.route", expected: 4) { Benchmark.consume(CloudflareContracts29.Accounts.Vectorize.V2.Indexes.Upsert.route) }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.List.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Create.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Get.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Replace.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Update.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Delete.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.List.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Create.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Get.route) }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Replace.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Update.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Delete.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.Scans.List.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.Scans.List.route) }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.Scans.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.Scans.Create.route) }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.Scans.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.Scans.Get.route) }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.Scans.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.Scans.Delete.route) }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.List.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Create.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Get.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Replace.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Update.route)
            }
            Self.record("CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Delete.route)
            }
        }
    }
#endif
