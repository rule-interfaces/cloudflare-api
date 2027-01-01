#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_37
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts37.Zones.CloudConnector.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CloudConnector.Rules.List.route) }
            Self.record("CloudflareContracts37.Zones.CloudConnector.Rules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CloudConnector.Rules.Replace.route) }
            Self.record("CloudflareContracts37.Zones.ContentUploadScan.Disable.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.ContentUploadScan.Disable.Create.route) }
            Self.record("CloudflareContracts37.Zones.ContentUploadScan.Enable.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.ContentUploadScan.Enable.Create.route) }
            Self.record("CloudflareContracts37.Zones.ContentUploadScan.Payloads.List.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.ContentUploadScan.Payloads.List.route) }
            Self.record("CloudflareContracts37.Zones.ContentUploadScan.Payloads.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.ContentUploadScan.Payloads.Create.route) }
            Self.record("CloudflareContracts37.Zones.ContentUploadScan.Payloads.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.ContentUploadScan.Payloads.Update.route) }
            Self.record("CloudflareContracts37.Zones.ContentUploadScan.Payloads.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.ContentUploadScan.Payloads.Delete.route) }
            Self.record("CloudflareContracts37.Zones.ContentUploadScan.Settings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.ContentUploadScan.Settings.Get.route) }
            Self.record("CloudflareContracts37.Zones.ContentUploadScan.Settings.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts37.Zones.ContentUploadScan.Settings.Replace.route)
            }
            Self.record("CloudflareContracts37.Zones.Ct.Alerting.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Ct.Alerting.Get.route) }
            Self.record("CloudflareContracts37.Zones.Ct.Alerting.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Ct.Alerting.Update.route) }
            Self.record("CloudflareContracts37.Zones.CustomCertificates.Prioritize.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts37.Zones.CustomCertificates.Prioritize.Replace.route)
            }
            Self.record("CloudflareContracts37.Zones.CustomCertificates.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCertificates.List.route) }
            Self.record("CloudflareContracts37.Zones.CustomCertificates.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCertificates.Create.route) }
            Self.record("CloudflareContracts37.Zones.CustomCertificates.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCertificates.Get.route) }
            Self.record("CloudflareContracts37.Zones.CustomCertificates.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCertificates.Update.route) }
            Self.record("CloudflareContracts37.Zones.CustomCertificates.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCertificates.Delete.route) }
            Self.record("CloudflareContracts37.Zones.CustomCsrs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCsrs.List.route) }
            Self.record("CloudflareContracts37.Zones.CustomCsrs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCsrs.Create.route) }
            Self.record("CloudflareContracts37.Zones.CustomCsrs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCsrs.Get.route) }
            Self.record("CloudflareContracts37.Zones.CustomCsrs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomCsrs.Delete.route) }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Get.route)
            }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Replace.route)
            }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.FallbackOrigin.Delete.route)
            }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.Quota.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.Quota.Get.route) }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Replace.route)
            }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.CertificatePack.Certificates.Delete.route)
            }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.List.route) }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.Create.route) }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.Get.route) }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.Update.route) }
            Self.record("CloudflareContracts37.Zones.CustomHostnames.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.CustomHostnames.Delete.route) }
            Self.record("CloudflareContracts37.Zones.CustomNs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomNs.Get.route) }
            Self.record("CloudflareContracts37.Zones.CustomNs.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomNs.Replace.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.Assets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.Assets.List.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.Assets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.Assets.Create.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.Assets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.Assets.Get.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.Assets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.Assets.Replace.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.Assets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.Assets.Delete.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.PreviewTokens.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.PreviewTokens.Create.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.List.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.Get.route) }
            Self.record("CloudflareContracts37.Zones.CustomPages.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.CustomPages.Replace.route) }
            Self.record("CloudflareContracts37.Zones.DcvDelegation.Uuid.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DcvDelegation.Uuid.Get.route) }
            Self.record("CloudflareContracts37.Zones.Devices.Policy.Certificates.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Devices.Policy.Certificates.Get.route) }
            Self.record("CloudflareContracts37.Zones.Devices.Policy.Certificates.Update.route", expected: 3) {
                Benchmark.consume(CloudflareContracts37.Zones.Devices.Policy.Certificates.Update.route)
            }
            Self.record("CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Get.route) }
            Self.record("CloudflareContracts37.Zones.DnsAnalytics.Report.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsAnalytics.Report.Get.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Batch.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Batch.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts37.Zones.DnsRecords.Export.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Export.Get.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Import.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Import.Create.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Scan.Review.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Scan.Review.List.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Scan.Review.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Scan.Review.Create.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Scan.Trigger.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Scan.Trigger.Create.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Scan.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Scan.Create.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Usage.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Usage.Get.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.List.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Create.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Get.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Replace.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Update.route) }
            Self.record("CloudflareContracts37.Zones.DnsRecords.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsRecords.Delete.route) }
            Self.record("CloudflareContracts37.Zones.DnsSettings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsSettings.Get.route) }
            Self.record("CloudflareContracts37.Zones.DnsSettings.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.DnsSettings.Update.route) }
            Self.record("CloudflareContracts37.Zones.Dnssec.Zsk.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Dnssec.Zsk.List.route) }
            Self.record("CloudflareContracts37.Zones.Dnssec.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Dnssec.Get.route) }
            Self.record("CloudflareContracts37.Zones.Dnssec.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Dnssec.Update.route) }
            Self.record("CloudflareContracts37.Zones.Dnssec.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Dnssec.Delete.route) }
            Self.record("CloudflareContracts37.Zones.Email.Auth.DmarcReports.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Auth.DmarcReports.Get.route) }
            Self.record("CloudflareContracts37.Zones.Email.Auth.DmarcReports.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Auth.DmarcReports.Update.route) }
            Self.record("CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Auth.Spf.Inspect.Get.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Disable.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Disable.Create.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Dns.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Dns.List.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Dns.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Dns.Create.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Dns.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Dns.Update.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Dns.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Dns.Delete.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Enable.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Enable.Create.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Get.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Rules.CatchAll.Replace.route)
            }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Rules.List.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Rules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Rules.Create.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Rules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Rules.Get.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Rules.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Rules.Replace.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Rules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Rules.Delete.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Unlock.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Unlock.Create.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Get.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Replace.route) }
            Self.record("CloudflareContracts37.Zones.Email.Routing.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Routing.Update.route) }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview.Create.route)
            }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.Status.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.Status.Get.route)
            }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.List.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.List.route) }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.Create.route)
            }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints.Get.route)
            }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.List.route) }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Create.route) }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Get.route) }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Update.route) }
            Self.record("CloudflareContracts37.Zones.Email.Sending.Subdomains.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Email.Sending.Subdomains.Delete.route) }
            Self.record("CloudflareContracts37.Zones.Entitlements.List.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Entitlements.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts37.Zones.Environments.PurgeCache.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.Environments.PurgeCache.Create.route) }
            Self.record("CloudflareContracts37.Zones.Environments.PurgeCache.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.Environments.PurgeCache.Delete.route) }
            Self.record("CloudflareContracts37.Zones.Environments.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Environments.Get.route) }
            Self.record("CloudflareContracts37.Zones.Environments.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Environments.Create.route) }
            Self.record("CloudflareContracts37.Zones.Environments.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Environments.Replace.route) }
            Self.record("CloudflareContracts37.Zones.Environments.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Environments.Update.route) }
            Self.record("CloudflareContracts37.Zones.Environments.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts37.Zones.Environments.Delete.route) }
            Self.record("CloudflareContracts37.Zones.Environments.InvalidateCache.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.Environments.InvalidateCache.route) }
            Self.record("CloudflareContracts37.Zones.Environments.Rollback.route", expected: 4) { Benchmark.consume(CloudflareContracts37.Zones.Environments.Rollback.route) }
        }
    }
#endif
