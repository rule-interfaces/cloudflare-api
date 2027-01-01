#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_43
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts43.Billing.AddressValidation.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Billing.AddressValidation.Create.route) }
            Self.record("CloudflareContracts43.Billing.RatePlans.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Billing.RatePlans.Get.route) }
            Self.record("CloudflareContracts43.Certificates.List.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Certificates.List.route) }
            Self.record("CloudflareContracts43.Certificates.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Certificates.Create.route) }
            Self.record("CloudflareContracts43.Certificates.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Certificates.Get.route) }
            Self.record("CloudflareContracts43.Certificates.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Certificates.Delete.route) }
            Self.record("CloudflareContracts43.Cws.Categories.Apis.List.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Cws.Categories.Apis.List.route) }
            Self.record("CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts43.Cws.Categories.Applications.Versions.Latest.Get.route)
            }
            Self.record("CloudflareContracts43.Cws.Categories.Applications.Versions.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts43.Cws.Categories.Applications.Versions.List.route)
            }
            Self.record("CloudflareContracts43.Cws.Categories.Applications.Versions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts43.Cws.Categories.Applications.Versions.Get.route)
            }
            Self.record("CloudflareContracts43.Cws.Categories.Applications.List.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Cws.Categories.Applications.List.route) }
            Self.record("CloudflareContracts43.Cws.Categories.Operations.List.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Cws.Categories.Operations.List.route) }
            Self.record("CloudflareContracts43.Cws.FilterSchema.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Cws.FilterSchema.Get.route) }
            Self.record("CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts43.Dns.Domainconnect.V2.DomainTemplates.Providers.Services.Get.route)
            }
            Self.record("CloudflareContracts43.Dns.Domainconnect.V2.Settings.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Dns.Domainconnect.V2.Settings.Get.route) }
            Self.record("CloudflareContracts43.Feedback.Diagnosis.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Feedback.Diagnosis.Get.route) }
            Self.record("CloudflareContracts43.Feedback.Send.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Feedback.Send.Create.route) }
            Self.record("CloudflareContracts43.Internal.Submit.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Internal.Submit.Create.route) }
            Self.record("CloudflareContracts43.Ips.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Ips.Get.route) }
            Self.record("CloudflareContracts43.Live.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Live.Get.route) }
            Self.record("CloudflareContracts43.Memberships.GetQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Memberships.GetQuery.route) }
            Self.record("CloudflareContracts43.Memberships.GetMembershipId.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Memberships.GetMembershipId.route) }
            Self.record("CloudflareContracts43.Memberships.Replace.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Memberships.Replace.route) }
            Self.record("CloudflareContracts43.Memberships.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Memberships.Delete.route) }
            Self.record("CloudflareContracts43.Oauth.Scopes.List.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Oauth.Scopes.List.route) }
            Self.record("CloudflareContracts43.Organizations.Accounts.List.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Accounts.List.route) }
            Self.record("CloudflareContracts43.Organizations.Billable.Usage.List.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Billable.Usage.List.route) }
            Self.record("CloudflareContracts43.Organizations.Invites.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Invites.Replace.route) }
            Self.record("CloudflareContracts43.Organizations.Logs.Audit.History.List.route", expected: 4) { Benchmark.consume(CloudflareContracts43.Organizations.Logs.Audit.History.List.route) }
            Self.record("CloudflareContracts43.Organizations.Logs.Audit.List.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Logs.Audit.List.route) }
            Self.record("CloudflareContracts43.Organizations.Members.List.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Members.List.route) }
            Self.record("CloudflareContracts43.Organizations.Members.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Members.Create.route) }
            Self.record("CloudflareContracts43.Organizations.Members.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Members.Get.route) }
            Self.record("CloudflareContracts43.Organizations.Members.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Members.Replace.route) }
            Self.record("CloudflareContracts43.Organizations.Members.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Members.Delete.route) }
            Self.record("CloudflareContracts43.Organizations.Policies.DefaultDeny.Accounts.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.DefaultDeny.Accounts.Get.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Get.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Replace.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Delete.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.DefaultDeny.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Policies.DefaultDeny.Get.route) }
            Self.record("CloudflareContracts43.Organizations.Policies.DefaultDeny.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.DefaultDeny.Replace.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Get.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Get.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Replace.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Delete.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Get.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Replace.route)
            }
            Self.record("CloudflareContracts43.Organizations.Policies.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Policies.Get.route) }
            Self.record("CloudflareContracts43.Organizations.Profile.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Profile.Get.route) }
            Self.record("CloudflareContracts43.Organizations.Profile.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Profile.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts43.Organizations.Shares.List.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.Shares.List.route) }
            Self.record("CloudflareContracts43.Organizations.List.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Organizations.List.route) }
            Self.record("CloudflareContracts43.Organizations.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Organizations.Create.route) }
            Self.record("CloudflareContracts43.Organizations.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Organizations.Get.route) }
            Self.record("CloudflareContracts43.Organizations.Replace.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Organizations.Replace.route) }
            Self.record("CloudflareContracts43.Organizations.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Organizations.Delete.route) }
            Self.record("CloudflareContracts43.Organizations.MembersBatchCreate.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Organizations.MembersBatchCreate.route) }
            Self.record("CloudflareContracts43.Pages.Assets.CheckMissing.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Pages.Assets.CheckMissing.Create.route) }
            Self.record("CloudflareContracts43.Pages.Assets.Upload.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Pages.Assets.Upload.Create.route) }
            Self.record("CloudflareContracts43.Pages.Assets.UpsertHashes.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Pages.Assets.UpsertHashes.Create.route) }
            Self.record("CloudflareContracts43.Pages.Webhooks.DeployHooks.Update.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Pages.Webhooks.DeployHooks.Update.route) }
            Self.record("CloudflareContracts43.Produce.Create.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Produce.Create.route) }
            Self.record("CloudflareContracts43.Ready.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Ready.Get.route) }
            Self.record("CloudflareContracts43.SignedUrl.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.SignedUrl.Get.route) }
            Self.record("CloudflareContracts43.Subscriptions.Batches.Ack.route", expected: 4) { Benchmark.consume(CloudflareContracts43.Subscriptions.Batches.Ack.route) }
            Self.record("CloudflareContracts43.Subscriptions.Batches.Extend.route", expected: 4) { Benchmark.consume(CloudflareContracts43.Subscriptions.Batches.Extend.route) }
            Self.record("CloudflareContracts43.Subscriptions.Batches.Nack.route", expected: 4) { Benchmark.consume(CloudflareContracts43.Subscriptions.Batches.Nack.route) }
            Self.record("CloudflareContracts43.Subscriptions.ListQuery.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Subscriptions.ListQuery.route) }
            Self.record("CloudflareContracts43.Subscriptions.CreateRequest.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Subscriptions.CreateRequest.route) }
            Self.record("CloudflareContracts43.Subscriptions.Get.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Subscriptions.Get.route) }
            Self.record("CloudflareContracts43.Subscriptions.Delete.route", expected: 2) { Benchmark.consume(CloudflareContracts43.Subscriptions.Delete.route) }
            Self.record("CloudflareContracts43.Subscriptions.Consume.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Subscriptions.Consume.route) }
            Self.record("CloudflareContracts43.Subscriptions.ListAccountOrZone.route", expected: 4) { Benchmark.consume(CloudflareContracts43.Subscriptions.ListAccountOrZone.route) }
            Self.record("CloudflareContracts43.Subscriptions.CreateAccountOrZone.route", expected: 4) { Benchmark.consume(CloudflareContracts43.Subscriptions.CreateAccountOrZone.route) }
            Self.record("CloudflareContracts43.Tenants.Accounts.List.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Tenants.Accounts.List.route) }
            Self.record("CloudflareContracts43.Tenants.CustomNs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Tenants.CustomNs.List.route) }
            Self.record("CloudflareContracts43.Tenants.CustomNs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Tenants.CustomNs.Create.route) }
            Self.record("CloudflareContracts43.Tenants.CustomNs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts43.Tenants.CustomNs.Delete.route) }
        }
    }
#endif
