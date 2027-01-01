#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_27
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts27.Accounts.Rum.SiteInfo.List.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.SiteInfo.List.List.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List.List.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.SiteInfo.Validate.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.SiteInfo.Validate.Get.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.SiteInfo.ZoneTag.List.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.SiteInfo.ZoneTag.List.List.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.SiteInfo.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.SiteInfo.Create.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.SiteInfo.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.SiteInfo.Get.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.SiteInfo.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.SiteInfo.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.SiteInfo.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.SiteInfo.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.V2.Rule.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.V2.Rule.Create.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.V2.Rule.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.V2.Rule.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.V2.Rule.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.V2.Rule.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.V2.Rules.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.V2.Rules.Get.route) }
            Self.record("CloudflareContracts27.Accounts.Rum.V2.Rules.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Rum.V2.Rules.Create.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Groups.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Groups.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Groups.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Groups.Create.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Groups.GetAccountIdGroupId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Groups.GetAccountIdGroupId.route)
            }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Groups.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Groups.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Groups.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Groups.Update.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Groups.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Groups.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.ResourceTypes.GetAccountId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.ResourceTypes.GetAccountId.route)
            }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.ResourceTypes.GetAccountIdResourceTypeId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.ResourceTypes.GetAccountIdResourceTypeId.route)
            }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Schemas.GetAccountId.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Schemas.GetAccountId.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Schemas.GetAccountIdSchemaId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Schemas.GetAccountIdSchemaId.route)
            }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.ServiceProviderConfig.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.ServiceProviderConfig.Get.route)
            }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Users.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Users.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Users.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Users.Create.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Users.GetAccountIdUserId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Users.GetAccountIdUserId.route)
            }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Users.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Users.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Users.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Users.Update.route) }
            Self.record("CloudflareContracts27.Accounts.Scim.V2.Users.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Scim.V2.Users.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Acls.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Acls.List.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Acls.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Acls.Create.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Acls.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Acls.Get.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Acls.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Acls.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Acls.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Acls.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Peers.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Peers.List.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Peers.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Peers.Create.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Peers.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Peers.Get.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Peers.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Peers.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Peers.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Peers.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Tsigs.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Tsigs.List.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Create.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Get.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Quota.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Quota.Get.route) }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.List.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Create.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.DeleteAccountIdStoreIdRequest.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.DeleteAccountIdStoreIdRequest.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Update.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.DeleteAccountIdStoreIdSecretId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.DeleteAccountIdStoreIdSecretId.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Duplicate.route", expected: 5) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Duplicate.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.List.route) }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Create.route) }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Get.route) }
            Self.record("CloudflareContracts27.Accounts.SecretsStore.Stores.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecretsStore.Stores.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.ListAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.ListAccountIdQuery.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.ListAccountIdIssueId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.ListAccountIdIssueId.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.List.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Get.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Get.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Create.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity.List.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue.List.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.Classification.Update.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.Context.Get.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.Dismiss.Replace.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Insights.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Insights.Get.route) }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Get.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings.Create.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Get.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Get.route)
            }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.State.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.State.Get.route) }
            Self.record("CloudflareContracts27.Accounts.SecurityCenter.State.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.SecurityCenter.State.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.Settings.Transformations.Workers.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Settings.Transformations.Workers.Get.route)
            }
            Self.record("CloudflareContracts27.Accounts.Settings.Transformations.Workers.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Settings.Transformations.Workers.Replace.route)
            }
            Self.record("CloudflareContracts27.Accounts.Settings.Transformations.Workers.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts27.Accounts.Settings.Transformations.Workers.Delete.route)
            }
            Self.record("CloudflareContracts27.Accounts.Settings.Transformations.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Settings.Transformations.List.route) }
            Self.record("CloudflareContracts27.Accounts.Settings.UtBilling.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Settings.UtBilling.Get.route) }
            Self.record("CloudflareContracts27.Accounts.Settings.UtBilling.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Settings.UtBilling.Update.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.ExcludedRecipients.List.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.ExcludedRecipients.List.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Create.route)
            }
            Self.record("CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Replace.route)
            }
            Self.record("CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Get.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Delete.route)
            }
            Self.record("CloudflareContracts27.Accounts.Shares.Recipients.List.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Recipients.List.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Recipients.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Recipients.Create.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Recipients.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Recipients.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Recipients.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Recipients.Get.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Recipients.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Recipients.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Resources.List.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Resources.List.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Resources.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Resources.Create.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Resources.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Resources.Get.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Resources.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Resources.Replace.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Resources.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Resources.Delete.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.List.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.List.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Create.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Get.route) }
            Self.record("CloudflareContracts27.Accounts.Shares.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Replace.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts27.Accounts.Shares.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts27.Accounts.Shares.Delete.route) }
        }
    }
#endif
