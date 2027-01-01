#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts6.Accounts.Dlp.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Settings.Get.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Settings.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Settings.Replace.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Settings.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Settings.Update.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Settings.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Settings.Delete.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Replace.route)
            }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Delete.route)
            }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.Worker.Status.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.Worker.Status.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.Worker.List.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.Worker.List.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.Worker.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.Worker.Create.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.Worker.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.Worker.Get.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.Worker.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.Worker.Replace.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.Worker.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.Worker.Delete.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.List.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.List.route) }
            Self.record("CloudflareContracts6.Accounts.Dlp.Validators.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts6.Accounts.Dlp.Validators.Get.route) }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Analytics.MonthlyReport.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Analytics.MonthlyReport.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Messages.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Delete.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Cancel.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Bulk.Cancel.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Move.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Release.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.List.route", expected: 3) { Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.List.route) }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Get.route) }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.MoveInvestigateId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.MoveInvestigateId.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reclassify.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reclassify.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Phishguard.Reports.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Batch.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Replace.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Update.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.AllowPolicies.Delete.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Replace.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Update.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Delete.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Update.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Delete.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.DeleteAccountIdRequest.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.DeleteAccountIdRequest.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Replace.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Update.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.DeleteAccountIdDomainId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.DeleteAccountIdDomainId.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Update.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Delete.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Update.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Delete.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Replace.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Update.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Delete.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Batch.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Batch.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.List.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Create.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Get.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Update.route)
            }
            Self.record("CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Delete.route)
            }
        }
    }
#endif
