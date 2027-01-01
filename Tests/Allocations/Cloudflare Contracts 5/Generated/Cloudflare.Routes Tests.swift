#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.List.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.CustomPromptTopics.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataClasses.List.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataClasses.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataClasses.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataClasses.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataClasses.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataClasses.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataClasses.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataClasses.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataClasses.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataClasses.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.List.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Create.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Get.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Replace.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Delete.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.List.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategories.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategories.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.List.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Get.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.Upload.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.Upload.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.Upload.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.Upload.Update.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.Versions.Entries.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.Versions.Entries.Update.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.Versions.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.Versions.Update.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.List.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Datasets.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Datasets.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.List.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Update.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Replace.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.DocumentFingerprints.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Email.AccountMapping.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Email.AccountMapping.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Email.AccountMapping.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Email.AccountMapping.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Email.Rules.List.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Email.Rules.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Email.Rules.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Email.Rules.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Email.Rules.Update.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Email.Rules.Update.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Email.Rules.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Email.Rules.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Email.Rules.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Email.Rules.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Email.Rules.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Email.Rules.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Custom.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Custom.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Integration.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Integration.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Integration.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Integration.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Integration.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Integration.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.List.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Entries.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Entries.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Limits.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Limits.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.PayloadLog.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.PayloadLog.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.PayloadLog.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.PayloadLog.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Custom.List.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Get.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Get.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Create.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Replace.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Delete.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.List.route", expected: 3) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.Profiles.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.Profiles.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Templates.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Templates.List.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Templates.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Templates.Get.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.LevelOrder.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.LevelOrder.Get.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.LevelOrder.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.LevelOrder.Replace.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.List.route", expected: 6) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.List.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Create.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Get.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Replace.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Levels.Delete.route)
            }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.List.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.List.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Create.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Get.route", expected: 5) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Get.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Replace.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Replace.route) }
            Self.record("CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Delete.route", expected: 4) { Benchmark.consume(CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Delete.route) }
        }
    }
#endif
