public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_5
public import Cloudflare_Contracts_6
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Coder
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Dlp.Profiles.Predefined.Item {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Predefined.Item {
    public var config: Cloudflare.Path.Account.Dlp.Profiles.Predefined.Item.Config { .init(contract: contract, accountId: accountId, profileId: profileId) }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Predefined.Item.Config {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Get {
        try await self.contract.accounts.dlp.profiles.predefined.config.get(accountId: self.accountId, profileId: self.profileId)
    }

    public func create(
        aiContextEnabled: Bool? = nil,
        allowedMatchCount: Int32? = nil,
        confidenceThreshold: String? = nil,
        enabledEntries: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]? = nil,
        ocrEnabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Create {
        try await self.contract.accounts.dlp.profiles.predefined.config.create(
            accountId: self.accountId,
            profileId: self.profileId,
            CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Request.Create(
                aiContextEnabled: aiContextEnabled,
                allowedMatchCount: allowedMatchCount,
                confidenceThreshold: confidenceThreshold,
                enabledEntries: enabledEntries,
                entries: entries,
                ocrEnabled: ocrEnabled
            )
        )
    }

    public func replace(
        aiContextEnabled: Bool? = nil,
        allowedMatchCount: Int32? = nil,
        confidenceThreshold: String? = nil,
        enabledEntries: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]? = nil,
        ocrEnabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Reply.Replace {
        try await self.contract.accounts.dlp.profiles.predefined.config.replace(
            accountId: self.accountId,
            profileId: self.profileId,
            CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Config.Request.Replace(
                aiContextEnabled: aiContextEnabled,
                allowedMatchCount: allowedMatchCount,
                confidenceThreshold: confidenceThreshold,
                enabledEntries: enabledEntries,
                entries: entries,
                ocrEnabled: ocrEnabled
            )
        )
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct SensitivityGroups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var sensitivityGroups: Cloudflare.Path.Account.Dlp.SensitivityGroups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroups {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Reply.List {
        try await self.contract.accounts.dlp.sensitivityGroups.list(accountId: self.accountId)
    }

    public func create(
        name: String,
        description: String? = nil,
        levels: [Cloudflare.DlpNewSensitivityLevel]? = nil,
        templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Reply.Create {
        try await self.contract.accounts.dlp.sensitivityGroups.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Request.Create(name: name, description: description, levels: levels, templateId: templateId)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroups {
    public struct Templates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroups {
    public var templates: Cloudflare.Path.Account.Dlp.SensitivityGroups.Templates { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroups.Templates {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Templates.Reply.List {
        try await self.contract.accounts.dlp.sensitivityGroups.templates.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroups {
    public struct Template: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroups {
    public func template(_ templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.SensitivityGroups.Template {
        .init(contract: contract, accountId: accountId, templateId: templateId)
    }
}

extension Cloudflare.Path.Account.Dlp.SensitivityGroups.Template {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.SensitivityGroups.Templates.Reply.Get {
        try await self.contract.accounts.dlp.sensitivityGroups.templates.get(accountId: self.accountId, templateId: self.templateId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var settings: Cloudflare.Path.Account.Dlp.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Settings {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Settings.Reply.Get { try await self.contract.accounts.dlp.settings.get(accountId: self.accountId) }

    public func replace(
        aiContextAnalysis: Bool? = nil,
        ocr: Bool? = nil,
        payloadLogging: CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace.PayloadLogging? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Settings.Reply.Replace {
        try await self.contract.accounts.dlp.settings.replace(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.Dlp.Settings.Request.Replace(aiContextAnalysis: aiContextAnalysis, ocr: ocr, payloadLogging: payloadLogging)
        )
    }

    public func update(
        aiContextAnalysis: Bool? = nil,
        ocr: Bool? = nil,
        payloadLogging: CloudflareContracts6.Accounts.Dlp.Settings.Request.Update.PayloadLogging? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Settings.Reply.Update {
        try await self.contract.accounts.dlp.settings.update(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.Dlp.Settings.Request.Update(aiContextAnalysis: aiContextAnalysis, ocr: ocr, payloadLogging: payloadLogging)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Settings.Reply.Delete {
        try await self.contract.accounts.dlp.settings.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Validators: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var validators: Cloudflare.Path.Account.Dlp.Validators { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Validators {
    public func list(kind: CloudflareContracts6.Accounts.Dlp.Validators.Request.ListQuery.Kind? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.Reply.List {
        try await self.contract.accounts.dlp.validators.list(accountId: self.accountId, CloudflareContracts6.Accounts.Dlp.Validators.Request.ListQuery(kind: kind))
    }
}

extension Cloudflare.Path.Account.Dlp.Validators {
    public struct ProximityWords: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Validators {
    public var proximityWords: Cloudflare.Path.Account.Dlp.Validators.ProximityWords { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Validators.ProximityWords {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.List {
        try await self.contract.accounts.dlp.validators.proximityWords.list(accountId: self.accountId)
    }

    public func create(name: String, words: [Cloudflare.DlpProximityWord]) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Create {
        try await self.contract.accounts.dlp.validators.proximityWords.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Request.Create(name: name, words: words)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Validators.ProximityWords {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Validators.ProximityWords {
    public func callAsFunction(_ validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Validators.ProximityWords.Item {
        .init(contract: contract, accountId: accountId, validatorId: validatorId)
    }
}

extension Cloudflare.Path.Account.Dlp.Validators.ProximityWords.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Get {
        try await self.contract.accounts.dlp.validators.proximityWords.get(accountId: self.accountId, validatorId: self.validatorId)
    }

    public func replace(name: String, words: [Cloudflare.DlpProximityWord]) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Replace {
        try await self.contract.accounts.dlp.validators.proximityWords.replace(
            accountId: self.accountId,
            validatorId: self.validatorId,
            CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Request.Replace(name: name, words: words)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.ProximityWords.Reply.Delete {
        try await self.contract.accounts.dlp.validators.proximityWords.delete(accountId: self.accountId, validatorId: self.validatorId)
    }
}

extension Cloudflare.Path.Account.Dlp.Validators {
    public struct Worker: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Validators {
    public var worker: Cloudflare.Path.Account.Dlp.Validators.Worker { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Validators.Worker {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.Worker.Reply.List {
        try await self.contract.accounts.dlp.validators.worker.list(accountId: self.accountId)
    }

    public func create(
        name: String,
        scriptTag: String,
        default: Cloudflare.DlpWorkerDefault? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.Worker.Reply.Create {
        try await self.contract.accounts.dlp.validators.worker.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.Dlp.Validators.Worker.Request.Create(name: name, scriptTag: scriptTag, default: `default`)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Validators.Worker {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Validators.Worker {
    public func callAsFunction(_ validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Validators.Worker.Item {
        .init(contract: contract, accountId: accountId, validatorId: validatorId)
    }
}

extension Cloudflare.Path.Account.Dlp.Validators.Worker.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.Worker.Reply.Get {
        try await self.contract.accounts.dlp.validators.worker.get(accountId: self.accountId, validatorId: self.validatorId)
    }

    public func replace(
        name: String,
        scriptTag: String,
        default: Cloudflare.DlpWorkerDefault? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.Worker.Reply.Replace {
        try await self.contract.accounts.dlp.validators.worker.replace(
            accountId: self.accountId,
            validatorId: self.validatorId,
            CloudflareContracts6.Accounts.Dlp.Validators.Worker.Request.Replace(name: name, scriptTag: scriptTag, default: `default`)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.Worker.Reply.Delete {
        try await self.contract.accounts.dlp.validators.worker.delete(accountId: self.accountId, validatorId: self.validatorId)
    }
}

extension Cloudflare.Path.Account.Dlp.Validators.Worker.Item {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let validatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Validators.Worker.Item {
    public var status: Cloudflare.Path.Account.Dlp.Validators.Worker.Item.Status { .init(contract: contract, accountId: accountId, validatorId: validatorId) }
}

extension Cloudflare.Path.Account.Dlp.Validators.Worker.Item.Status {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.Dlp.Validators.Worker.Status.Reply.Get {
        try await self.contract.accounts.dlp.validators.worker.status.get(accountId: self.accountId, validatorId: self.validatorId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct DataClass: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dataClassId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp {
    public func dataClass(_ dataClassId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.DataClass {
        .init(contract: contract, accountId: accountId, dataClassId: dataClassId)
    }
}

extension Cloudflare.Path.Account.Dlp.DataClass {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataClasses.Reply.Get {
        try await self.contract.accounts.dlp.dataClasses.get(accountId: self.accountId, dataClassId: self.dataClassId)
    }

    public func replace(
        dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        description: String? = nil,
        expression: String? = nil,
        name: String? = nil,
        sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataClasses.Reply.Replace {
        try await self.contract.accounts.dlp.dataClasses.replace(
            accountId: self.accountId,
            dataClassId: self.dataClassId,
            CloudflareContracts5.Accounts.Dlp.DataClasses.Request.Replace(dataTags: dataTags, description: description, expression: expression, name: name, sensitivityLevels: sensitivityLevels)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataClasses.Reply.Delete {
        try await self.contract.accounts.dlp.dataClasses.delete(accountId: self.accountId, dataClassId: self.dataClassId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Category: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp {
    public func category(_ categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Category { .init(contract: contract, accountId: accountId, categoryId: categoryId) }
}

extension Cloudflare.Path.Account.Dlp.Category {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Get {
        try await self.contract.accounts.dlp.dataTagCategories.get(accountId: self.accountId, categoryId: self.categoryId)
    }

    public func replace(
        description: String? = nil,
        name: String? = nil,
        tags: [Cloudflare.DlpDataTagCategoryTagUpdate]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Replace {
        try await self.contract.accounts.dlp.dataTagCategories.replace(
            accountId: self.accountId,
            categoryId: self.categoryId,
            CloudflareContracts5.Accounts.Dlp.DataTagCategories.Request.Replace(description: description, name: name, tags: tags)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.Reply.Delete {
        try await self.contract.accounts.dlp.dataTagCategories.delete(accountId: self.accountId, categoryId: self.categoryId)
    }
}

extension Cloudflare.Path.Account.Dlp.Category {
    public struct DataTags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Category {
    public var dataTags: Cloudflare.Path.Account.Dlp.Category.DataTags { .init(contract: contract, accountId: accountId, categoryId: categoryId) }
}

extension Cloudflare.Path.Account.Dlp.Category.DataTags {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Reply.List {
        try await self.contract.accounts.dlp.dataTagCategories.dataTags.list(accountId: self.accountId, categoryId: self.categoryId)
    }

    public func create(name: String, description: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Reply.Create {
        try await self.contract.accounts.dlp.dataTagCategories.dataTags.create(
            accountId: self.accountId,
            categoryId: self.categoryId,
            CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Request.Create(name: name, description: description)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Category {
    public struct Tag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let tagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Category {
    public func tag(_ tagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Category.Tag {
        .init(contract: contract, accountId: accountId, categoryId: categoryId, tagId: tagId)
    }
}

extension Cloudflare.Path.Account.Dlp.Category.Tag {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Reply.Get {
        try await self.contract.accounts.dlp.dataTagCategories.dataTags.get(accountId: self.accountId, categoryId: self.categoryId, tagId: self.tagId)
    }

    public func replace(description: String? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Reply.Replace {
        try await self.contract.accounts.dlp.dataTagCategories.dataTags.replace(
            accountId: self.accountId,
            categoryId: self.categoryId,
            tagId: self.tagId,
            CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Request.Replace(description: description, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategories.DataTags.Reply.Delete {
        try await self.contract.accounts.dlp.dataTagCategories.dataTags.delete(accountId: self.accountId, categoryId: self.categoryId, tagId: self.tagId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Template: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp {
    public func template(_ templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Template { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Cloudflare.Path.Account.Dlp.Template {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates.Reply.Get {
        try await self.contract.accounts.dlp.dataTagCategoryTemplates.get(accountId: self.accountId, templateId: self.templateId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp {
    public func dataset(_ datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Dataset { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.Dlp.Dataset {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Datasets.Reply.Get {
        try await self.contract.accounts.dlp.datasets.get(accountId: self.accountId, datasetId: self.datasetId)
    }

    public func replace(caseSensitive: Bool? = nil, description: String? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Datasets.Reply.Replace {
        try await self.contract.accounts.dlp.datasets.replace(
            accountId: self.accountId,
            datasetId: self.datasetId,
            CloudflareContracts5.Accounts.Dlp.Datasets.Request.Replace(caseSensitive: caseSensitive, description: description, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.dlp.datasets.delete(accountId: self.accountId, datasetId: self.datasetId) }
}

extension Cloudflare.Path.Account.Dlp.Dataset {
    public struct Upload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset {
    public var upload: Cloudflare.Path.Account.Dlp.Dataset.Upload { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Upload {
    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Datasets.Upload.Reply.Create {
        try await self.contract.accounts.dlp.datasets.upload.create(accountId: self.accountId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Upload {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let version: Int64
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Upload {
    public func callAsFunction(_ version: Int64) -> Cloudflare.Path.Account.Dlp.Dataset.Upload.Item { .init(contract: contract, accountId: accountId, datasetId: datasetId, version: version) }
}

extension Cloudflare.Path.Account.Dlp.Dataset.Upload.Item {
    public func update(_ request: [Byte]) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Datasets.Upload.Reply.Update {
        try await self.contract.accounts.dlp.datasets.upload.update(accountId: self.accountId, datasetId: self.datasetId, version: self.version, request)
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Dataset {
    public var versions: Cloudflare.Path.Account.Dlp.Dataset.Versions { .init(contract: contract, accountId: accountId, datasetId: datasetId) }
}
