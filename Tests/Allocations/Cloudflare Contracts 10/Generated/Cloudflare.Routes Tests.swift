#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_10
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails.Get.route)
            }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.Submitted.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.Submitted.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.Submitted.GetAccountIdReportId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.Submitted.GetAccountIdReportId.route)
            }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility.Get.route)
            }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.Emails.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.Emails.Get.route) }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Create.route)
            }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.Mitigations.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.Mitigations.Get.route) }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.GetAccountIdQuery.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.GetAccountIdQuery.route) }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.GetAccountIdReportId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.GetAccountIdReportId.route)
            }
            Self.record("CloudflareContracts10.Accounts.AbuseReports.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.AbuseReports.Update.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Content.V2.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Content.V2.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Content.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Content.Replace.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Deployments.GetAccountIdScriptNameQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.GetAccountIdScriptNameQuery.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Create.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Deployments.GetAccountIdScriptNameDeploymentId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.GetAccountIdScriptNameDeploymentId.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Delete.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Replace.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Get.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Update.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Secrets.List.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.List.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Replace.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Delete.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Update.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Settings.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Settings.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Settings.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Settings.Update.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Create.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Delete.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Tails.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Tails.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Tails.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Tails.Create.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Tails.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Tails.Delete.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Replace.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Versions.GetAccountIdScriptNameQuery.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Versions.GetAccountIdScriptNameQuery.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Versions.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Versions.Create.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Versions.GetAccountIdScriptNameVersionId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Versions.GetAccountIdScriptNameVersionId.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.List.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.List.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Replace.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.Delete.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.AssetsUploadSession.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.AssetsUploadSession.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.ReplaceJavascript.route", expected: 3) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.ReplaceJavascript.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Scripts.ReplaceJavascriptScriptName.route", expected: 3) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Scripts.ReplaceJavascriptScriptName.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.ScriptsSearch.List.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.ScriptsSearch.List.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Get.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Replace.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Get.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Update.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts10.Accounts.Workers.Subdomain.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Subdomain.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Subdomain.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Subdomain.Replace.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Subdomain.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Subdomain.Delete.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Update.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.List.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Create.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Get.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Delete.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Profile.route", expected: 6) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Profile.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.CreateMultipart.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.CreateMultipart.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.List.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.List.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Create.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Replace.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Update.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Previews.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Previews.Delete.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Get.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Update.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Versions.List.route", expected: 4) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Versions.List.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Versions.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Versions.Create.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Versions.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Versions.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Versions.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Versions.Delete.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Versions.Profile.route", expected: 5) {
                Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Versions.Profile.route)
            }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.List.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.List.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Create.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Get.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Replace.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Update.route) }
            Self.record("CloudflareContracts10.Accounts.Workers.Workers.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts10.Accounts.Workers.Workers.Delete.route) }
        }
    }
#endif
