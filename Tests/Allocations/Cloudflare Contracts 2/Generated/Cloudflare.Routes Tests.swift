#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Get.route) }
            Self.record("CloudflareContracts2.Accounts.Access.SamlCertificates.List.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.SamlCertificates.List.route) }
            Self.record("CloudflareContracts2.Accounts.Access.SamlCertificates.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.SamlCertificates.Get.route) }
            Self.record("CloudflareContracts2.Accounts.Access.SamlCertificates.Rotate.route", expected: 5) { Benchmark.consume(CloudflareContracts2.Accounts.Access.SamlCertificates.Rotate.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Seats.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Seats.Update.route) }
            Self.record("CloudflareContracts2.Accounts.Access.ServiceTokens.List.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.ServiceTokens.List.route) }
            Self.record("CloudflareContracts2.Accounts.Access.ServiceTokens.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.ServiceTokens.Create.route) }
            Self.record("CloudflareContracts2.Accounts.Access.ServiceTokens.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.ServiceTokens.Get.route) }
            Self.record("CloudflareContracts2.Accounts.Access.ServiceTokens.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.ServiceTokens.Replace.route) }
            Self.record("CloudflareContracts2.Accounts.Access.ServiceTokens.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.ServiceTokens.Delete.route) }
            Self.record("CloudflareContracts2.Accounts.Access.ServiceTokens.Refresh.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.ServiceTokens.Refresh.route) }
            Self.record("CloudflareContracts2.Accounts.Access.ServiceTokens.Rotate.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.ServiceTokens.Rotate.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Tags.List.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Tags.List.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Tags.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Tags.Create.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Tags.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Tags.Get.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Tags.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Tags.Replace.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Tags.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Tags.Delete.route) }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Users.GetAccountIdUserPopulationIdQuery.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Users.GetAccountIdUserPopulationIdQuery.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Users.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Users.GetAccountIdUserPopulationIdUserId.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Users.GetAccountIdUserPopulationIdUserId.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Users.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Replace.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Users.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Update.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Users.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Users.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.List.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.List.route) }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Create.route) }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Get.route) }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Replace.route) }
            Self.record("CloudflareContracts2.Accounts.Access.UserPopulations.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.UserPopulations.Delete.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Users.ActiveSessions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.ActiveSessions.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.Users.ActiveSessions.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.ActiveSessions.Get.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Users.FailedLogins.List.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.FailedLogins.List.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Users.LastSeenIdentity.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.LastSeenIdentity.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.Users.MfaAuthenticators.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.MfaAuthenticators.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.Access.Users.Passkeys.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.Passkeys.Delete.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Users.List.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.List.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Users.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.Create.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Users.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.Get.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Users.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.Replace.route) }
            Self.record("CloudflareContracts2.Accounts.Access.Users.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.Access.Users.Delete.route) }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.ById.Relationships.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Catalog.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Catalog.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Create.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Update.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.UpdateCategoryId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.UpdateCategoryId.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Categories.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.List.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Replace.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Events.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Events.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Tags.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Tags.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Update.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Relationships.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.DeleteAccountIdDatasetIdQuery.route", expected: 6) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.DeleteAccountIdDatasetIdQuery.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Update.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.DeleteAccountIdDatasetIdIndicatorId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.DeleteAccountIdDatasetIdIndicatorId.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Replace.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Permissions.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Tags.Indicators.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.TargetIndustries.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.TargetIndustries.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.List.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.List.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Update.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.UpdateDatasetId.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.UpdateDatasetId.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Copy.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Copy.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Move.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Move.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Replace.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Replace.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Raw.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Raw.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Delete.route", expected: 6) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Update.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.UpdateCategoryId.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.UpdateCategoryId.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Delete.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Delete.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Create.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Graph.Get.route) }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.Graphql.Create.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.Graphql.Create.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.IndicatorTypes.Get.route)
            }
            Self.record("CloudflareContracts2.Accounts.CloudforceOne.Events.LegacyIndicatorTypes.Get.route", expected: 3) {
                Benchmark.consume(CloudflareContracts2.Accounts.CloudforceOne.Events.LegacyIndicatorTypes.Get.route)
            }
        }
    }
#endif
