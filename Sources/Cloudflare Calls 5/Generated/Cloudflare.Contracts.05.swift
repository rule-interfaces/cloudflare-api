public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_5
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Dlp.Email {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Email {
    public var rules: Cloudflare.Path.Account.Dlp.Email.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Email.Rules {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Email.Rules.Reply.List {
        try await self.contract.accounts.dlp.email.rules.list(accountId: self.accountId)
    }

    public func create(
        action: CloudflareContracts5.Accounts.Dlp.Email.Rules.Request.Create.Action,
        conditions: [Cloudflare.DlpEmailRuleCondition],
        enabled: Bool,
        name: String,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Email.Rules.Reply.Create {
        try await self.contract.accounts.dlp.email.rules.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Email.Rules.Request.Create(action: action, conditions: conditions, enabled: enabled, name: name, description: description)
        )
    }

    public func update(newPriorities: [String: Int32]) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Email.Rules.Reply.Update {
        try await self.contract.accounts.dlp.email.rules.update(accountId: self.accountId, CloudflareContracts5.Accounts.Dlp.Email.Rules.Request.Update(newPriorities: newPriorities))
    }
}

extension Cloudflare.Path.Account.Dlp.Email {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Email {
    public func rule(_ ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Email.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Dlp.Email.Rule {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Email.Rules.Reply.Get {
        try await self.contract.accounts.dlp.email.rules.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func replace(
        action: CloudflareContracts5.Accounts.Dlp.Email.Rules.Request.Replace.Action,
        conditions: [Cloudflare.DlpEmailRuleCondition],
        enabled: Bool,
        name: String,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Email.Rules.Reply.Replace {
        try await self.contract.accounts.dlp.email.rules.replace(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts5.Accounts.Dlp.Email.Rules.Request.Replace(action: action, conditions: conditions, enabled: enabled, name: name, description: description)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Email.Rules.Reply.Delete {
        try await self.contract.accounts.dlp.email.rules.delete(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Entries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var entries: Cloudflare.Path.Account.Dlp.Entries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Reply.List { try await self.contract.accounts.dlp.entries.list(accountId: self.accountId) }

    public func create(
        enabled: Bool,
        name: String,
        pattern: Cloudflare.DlpPattern,
        description: String? = nil,
        profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Reply.Create {
        try await self.contract.accounts.dlp.entries.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Entries.Request.Create(enabled: enabled, name: name, pattern: pattern, description: description, profileId: profileId, validatorIds: validatorIds)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public struct Custom: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public var custom: Cloudflare.Path.Account.Dlp.Entries.Custom { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Entries.Custom {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Entries.Custom {
    public func callAsFunction(_ entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Entries.Custom.Item {
        .init(contract: contract, accountId: accountId, entryId: entryId)
    }
}

extension Cloudflare.Path.Account.Dlp.Entries.Custom.Item {
    public func replace(
        name: String,
        pattern: Cloudflare.DlpPattern,
        enabled: Bool,
        description: String? = nil,
        validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Custom.Reply.Replace {
        try await self.contract.accounts.dlp.entries.custom.replace(
            accountId: self.accountId,
            entryId: self.entryId,
            CloudflareContracts5.Accounts.Dlp.Entries.Custom.Request.Replace(name: name, pattern: pattern, enabled: enabled, description: description, validatorIds: validatorIds)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public struct Integration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public var integration: Cloudflare.Path.Account.Dlp.Entries.Integration { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Entries.Integration {
    public func create(
        enabled: Bool,
        entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Integration.Reply.Create {
        try await self.contract.accounts.dlp.entries.integration.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Entries.Integration.Request.Create(enabled: enabled, entryId: entryId, profileId: profileId)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Entries.Integration {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Entries.Integration {
    public func callAsFunction(_ entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Entries.Integration.Item {
        .init(contract: contract, accountId: accountId, entryId: entryId)
    }
}

extension Cloudflare.Path.Account.Dlp.Entries.Integration.Item {
    public func replace(enabled: Bool) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Integration.Reply.Replace {
        try await self.contract.accounts.dlp.entries.integration.replace(
            accountId: self.accountId,
            entryId: self.entryId,
            CloudflareContracts5.Accounts.Dlp.Entries.Integration.Request.Replace(enabled: enabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Integration.Reply.Delete {
        try await self.contract.accounts.dlp.entries.integration.delete(accountId: self.accountId, entryId: self.entryId)
    }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public struct Predefined: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public var predefined: Cloudflare.Path.Account.Dlp.Entries.Predefined { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Entries.Predefined {
    public func create(
        enabled: Bool,
        entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Reply.Create {
        try await self.contract.accounts.dlp.entries.predefined.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Request.Create(enabled: enabled, entryId: entryId, profileId: profileId)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Entries.Predefined {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Entries.Predefined {
    public func callAsFunction(_ entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Entries.Predefined.Item {
        .init(contract: contract, accountId: accountId, entryId: entryId)
    }
}

extension Cloudflare.Path.Account.Dlp.Entries.Predefined.Item {
    public func replace(enabled: Bool) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Reply.Replace {
        try await self.contract.accounts.dlp.entries.predefined.replace(
            accountId: self.accountId,
            entryId: self.entryId,
            CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Request.Replace(enabled: enabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Predefined.Reply.Delete {
        try await self.contract.accounts.dlp.entries.predefined.delete(accountId: self.accountId, entryId: self.entryId)
    }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Entries {
    public func callAsFunction(_ entryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Entries.Item { .init(contract: contract, accountId: accountId, entryId: entryId) }
}

extension Cloudflare.Path.Account.Dlp.Entries.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Reply.Get {
        try await self.contract.accounts.dlp.entries.get(accountId: self.accountId, entryId: self.entryId)
    }

    public func replace(
        enabled: Bool,
        type: CloudflareContracts5.Accounts.Dlp.Entries.Request.Replace.TypeValue,
        description: String? = nil,
        name: String? = nil,
        pattern: Cloudflare.DlpPattern? = nil,
        validatorIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Reply.Replace {
        try await self.contract.accounts.dlp.entries.replace(
            accountId: self.accountId,
            entryId: self.entryId,
            CloudflareContracts5.Accounts.Dlp.Entries.Request.Replace(enabled: enabled, type: type, description: description, name: name, pattern: pattern, validatorIds: validatorIds)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Entries.Reply.Delete {
        try await self.contract.accounts.dlp.entries.delete(accountId: self.accountId, entryId: self.entryId)
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Limits: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var limits: Cloudflare.Path.Account.Dlp.Limits { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Limits {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Limits.Reply.Get { try await self.contract.accounts.dlp.limits.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Patterns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var patterns: Cloudflare.Path.Account.Dlp.Patterns { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Patterns {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Patterns {
    public var validate: Cloudflare.Path.Account.Dlp.Patterns.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Patterns.Validate {
    public func create(regex: String, maxMatchBytes: Int32? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Reply.Create {
        try await self.contract.accounts.dlp.patterns.validate.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Patterns.Validate.Request.Create(regex: regex, maxMatchBytes: maxMatchBytes)
        )
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct PayloadLog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var payloadLog: Cloudflare.Path.Account.Dlp.PayloadLog { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.PayloadLog {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Get { try await self.contract.accounts.dlp.payloadLog.get(accountId: self.accountId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        maskingLevel: CloudflareContracts5.Accounts.Dlp.PayloadLog.Request.Replace.MaskingLevel? = nil,
        publicKey: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.PayloadLog.Reply.Replace {
        try await self.contract.accounts.dlp.payloadLog.replace(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.PayloadLog.Request.Replace(maskingLevel: maskingLevel, publicKey: publicKey)
        )
    }
}

extension Cloudflare.Path.Account.Dlp {
    public struct Profiles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp {
    public var profiles: Cloudflare.Path.Account.Dlp.Profiles { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Profiles {
    public func list(all: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Reply.List {
        try await self.contract.accounts.dlp.profiles.list(accountId: self.accountId, CloudflareContracts5.Accounts.Dlp.Profiles.Request.ListQuery(all: all))
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles {
    public struct Custom: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles {
    public var custom: Cloudflare.Path.Account.Dlp.Profiles.Custom { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Custom {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.List {
        try await self.contract.accounts.dlp.profiles.custom.list(accountId: self.accountId)
    }

    public func create(
        name: String,
        aiContextEnabled: Bool? = nil,
        allowedMatchCount: Int32? = nil,
        confidenceThreshold: String? = nil,
        contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Create.ContextAwareness? = nil,
        dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        description: String? = nil,
        entries: [Cloudflare.DlpEntryOfNewProfile]? = nil,
        ocrEnabled: Bool? = nil,
        sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]? = nil,
        sharedEntries: [Cloudflare.DlpNewSharedEntry]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Create {
        try await self.contract.accounts.dlp.profiles.custom.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Create(
                name: name,
                aiContextEnabled: aiContextEnabled,
                allowedMatchCount: allowedMatchCount,
                confidenceThreshold: confidenceThreshold,
                contextAwareness: contextAwareness,
                dataClasses: dataClasses,
                dataTags: dataTags,
                description: description,
                entries: entries,
                ocrEnabled: ocrEnabled,
                sensitivityLevels: sensitivityLevels,
                sharedEntries: sharedEntries
            )
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Custom {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Custom {
    public func callAsFunction(_ profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Profiles.Custom.Item {
        .init(contract: contract, accountId: accountId, profileId: profileId)
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Custom.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Get {
        try await self.contract.accounts.dlp.profiles.custom.get(accountId: self.accountId, profileId: self.profileId)
    }

    public func replace(
        name: String,
        aiContextEnabled: Bool? = nil,
        allowedMatchCount: Int32? = nil,
        confidenceThreshold: String? = nil,
        contextAwareness: Cloudflare.DlpContextAwareness? = nil,
        dataClasses: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        description: String? = nil,
        entries: [Cloudflare.DlpProfileEntryUpdate]? = nil,
        ocrEnabled: Bool? = nil,
        sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]? = nil,
        sharedEntries: [Cloudflare.DlpSharedEntryUpdate]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Replace {
        try await self.contract.accounts.dlp.profiles.custom.replace(
            accountId: self.accountId,
            profileId: self.profileId,
            CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Request.Replace(
                name: name,
                aiContextEnabled: aiContextEnabled,
                allowedMatchCount: allowedMatchCount,
                confidenceThreshold: confidenceThreshold,
                contextAwareness: contextAwareness,
                dataClasses: dataClasses,
                dataTags: dataTags,
                description: description,
                entries: entries,
                ocrEnabled: ocrEnabled,
                sensitivityLevels: sensitivityLevels,
                sharedEntries: sharedEntries
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Custom.Reply.Delete {
        try await self.contract.accounts.dlp.profiles.custom.delete(accountId: self.accountId, profileId: self.profileId)
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles {
    public struct Integration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles {
    public var integration: Cloudflare.Path.Account.Dlp.Profiles.Integration { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Integration {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Integration {
    public func callAsFunction(_ profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Profiles.Integration.Item {
        .init(contract: contract, accountId: accountId, profileId: profileId)
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Integration.Item {
    public func delete(recursive: Int32? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Reply.Delete {
        try await self.contract.accounts.dlp.profiles.integration.delete(
            accountId: self.accountId,
            profileId: self.profileId,
            CloudflareContracts5.Accounts.Dlp.Profiles.Integration.Request.DeleteQuery(recursive: recursive)
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Integration.Item {
    public struct References: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Integration.Item {
    public var references: Cloudflare.Path.Account.Dlp.Profiles.Integration.Item.References { .init(contract: contract, accountId: accountId, profileId: profileId) }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Integration.Item.References {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Integration.References.Reply.Get {
        try await self.contract.accounts.dlp.profiles.integration.references.get(accountId: self.accountId, profileId: self.profileId)
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles {
    public struct Predefined: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles {
    public var predefined: Cloudflare.Path.Account.Dlp.Profiles.Predefined { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Predefined {
    public func create(
        profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        aiContextEnabled: Bool? = nil,
        allowedMatchCount: Int32? = nil,
        confidenceThreshold: String? = nil,
        contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Create.ContextAwareness? = nil,
        entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]? = nil,
        ocrEnabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Create {
        try await self.contract.accounts.dlp.profiles.predefined.create(
            accountId: self.accountId,
            CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Create(
                profileId: profileId,
                aiContextEnabled: aiContextEnabled,
                allowedMatchCount: allowedMatchCount,
                confidenceThreshold: confidenceThreshold,
                contextAwareness: contextAwareness,
                entries: entries,
                ocrEnabled: ocrEnabled
            )
        )
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Predefined {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Predefined {
    public func callAsFunction(_ profileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Dlp.Profiles.Predefined.Item {
        .init(contract: contract, accountId: accountId, profileId: profileId)
    }
}

extension Cloudflare.Path.Account.Dlp.Profiles.Predefined.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Get {
        try await self.contract.accounts.dlp.profiles.predefined.get(accountId: self.accountId, profileId: self.profileId)
    }

    public func replace(
        aiContextEnabled: Bool? = nil,
        allowedMatchCount: Int32? = nil,
        confidenceThreshold: String? = nil,
        contextAwareness: CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Replace.ContextAwareness? = nil,
        entries: [Cloudflare.DlpPredefinedProfileEntryUpdate]? = nil,
        ocrEnabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Replace {
        try await self.contract.accounts.dlp.profiles.predefined.replace(
            accountId: self.accountId,
            profileId: self.profileId,
            CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Request.Replace(
                aiContextEnabled: aiContextEnabled,
                allowedMatchCount: allowedMatchCount,
                confidenceThreshold: confidenceThreshold,
                contextAwareness: contextAwareness,
                entries: entries,
                ocrEnabled: ocrEnabled
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts5.Accounts.Dlp.Profiles.Predefined.Reply.Delete {
        try await self.contract.accounts.dlp.profiles.predefined.delete(accountId: self.accountId, profileId: self.profileId)
    }
}
