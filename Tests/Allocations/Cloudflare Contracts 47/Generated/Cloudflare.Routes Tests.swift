#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_47
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Banner.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Banner.Get.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Binary.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Binary.Create.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Binary.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Binary.Get.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Events.List.route", expected: 5) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Events.List.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Events.CreateAccountId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Events.CreateAccountId.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Events.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Events.Get.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Events.Post.route", expected: 4) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Events.Post.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Events.UpdateEventId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Events.UpdateEventId.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Replace.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Delete.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Types.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Types.List.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.New.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.New.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.List.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Replace.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Asset.Delete.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.New.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Replace.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Message.Delete.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Create.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Get.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Replace.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Requests.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Requests.Delete.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.List.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Cancel.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Cancel.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Resubmit.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Resubmit.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Replace.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Delete.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.List.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Stats.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Stats.Get.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Replace.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Resubmit.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Resubmit.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.List.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Get.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Replace.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Delete.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Test.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Test.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Tree.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Tree.Get.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.List.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Create.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.DeleteAccountId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.DeleteAccountId.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Get.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.Replace.route) }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Rules.DeleteAccountIdId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Rules.DeleteAccountIdId.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.List.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Create.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Update.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Delete.route)
            }
            Self.record("CloudflareContracts47.Accounts.CloudforceOne.Scans.Results.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts47.Accounts.CloudforceOne.Scans.Results.Get.route)
            }
            Self.record("CloudflareContracts47.Zones.List.route", expected: 2) { Benchmark.consume(CloudflareContracts47.Zones.List.route) }
            Self.record("CloudflareContracts47.Zones.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts47.Zones.Create.route) }
            Self.record("CloudflareContracts47.Zones.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts47.Zones.Get.route) }
            Self.record("CloudflareContracts47.Zones.Update.route", expected: 2) { Benchmark.consume(CloudflareContracts47.Zones.Update.route) }
            Self.record("CloudflareContracts47.Zones.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts47.Zones.Delete.route) }
            Self.record("CloudflareContracts47.Zones.InvalidateCache.route", expected: 3) { Benchmark.consume(CloudflareContracts47.Zones.InvalidateCache.route) }
        }
    }
#endif
