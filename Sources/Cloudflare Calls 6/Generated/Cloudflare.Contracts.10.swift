public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_23
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Account.Media.Item.Language {
    public struct Vtt: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
        package let language: String
    }
}

extension Cloudflare.Path.Account.Media.Item.Language {
    public var vtt: Cloudflare.Path.Account.Media.Item.Language.Vtt { .init(contract: contract, accountId: accountId, identifier: identifier, language: language) }
}

extension Cloudflare.Path.Account.Media.Item.Language.Vtt {
    public func get() async throws(Cloudflare.Failure) -> String {
        try await self.contract.accounts.media.captions.vtt.get(accountId: self.accountId, identifier: self.identifier, language: self.language)
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public struct DownloadType: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identifier: String
        package let downloadType: String
    }
}

extension Cloudflare.Path.Account.Media.Item {
    public func downloadType(_ downloadType: String) -> Cloudflare.Path.Account.Media.Item.DownloadType {
        .init(contract: contract, accountId: accountId, identifier: identifier, downloadType: downloadType)
    }
}

extension Cloudflare.Path.Account.Media.Item.DownloadType {
    public func update() async throws(Cloudflare.Failure) -> Cloudflare.StreamDownloadsResponse {
        try await self.contract.accounts.media.downloads.update(accountId: self.accountId, identifier: self.identifier, downloadType: self.downloadType)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.StreamDeletedResponse {
        try await self.contract.accounts.media.downloads.delete(accountId: self.accountId, identifier: self.identifier, downloadType: self.downloadType)
    }
}

extension Cloudflare.Path.Account {
    public struct Members: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var members: Cloudflare.Path.Account.Members { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Members {
    public func list(
        order: CloudflareContracts23.Accounts.Members.Request.ListQuery.Order? = nil,
        status: CloudflareContracts23.Accounts.Members.Request.ListQuery.Status? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts23.Accounts.Members.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionMemberResponseWithPolicies {
        try await self.contract.accounts.members.list(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Members.Request.ListQuery(order: order, status: status, page: page, perPage: perPage, direction: direction)
        )
    }

    public func create(_ request: CloudflareContracts23.Accounts.Members.Request.CreateBody) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMemberResponseWithPolicies {
        try await self.contract.accounts.members.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account {
    public struct Mnm: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var mnm: Cloudflare.Path.Account.Mnm { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Mnm {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Mnm {
    public var config: Cloudflare.Path.Account.Mnm.Config { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Mnm.Config {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse { try await self.contract.accounts.mnm.config.get(accountId: self.accountId) }

    public func create(
        defaultSampling: Double,
        name: String,
        routerIps: [String]? = nil,
        warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse {
        try await self.contract.accounts.mnm.config.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Mnm.Config.Request.Create(defaultSampling: defaultSampling, name: name, routerIps: routerIps, warpDevices: warpDevices)
        )
    }

    public func replace(
        defaultSampling: Double,
        name: String,
        routerIps: [String]? = nil,
        warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse {
        try await self.contract.accounts.mnm.config.replace(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Mnm.Config.Request.Replace(defaultSampling: defaultSampling, name: name, routerIps: routerIps, warpDevices: warpDevices)
        )
    }

    public func update(
        defaultSampling: Double? = nil,
        name: String? = nil,
        routerIps: [String]? = nil,
        warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse {
        try await self.contract.accounts.mnm.config.update(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Mnm.Config.Request.Update(defaultSampling: defaultSampling, name: name, routerIps: routerIps, warpDevices: warpDevices)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse { try await self.contract.accounts.mnm.config.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Mnm.Config {
    public struct Full: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Mnm.Config {
    public var full: Cloudflare.Path.Account.Mnm.Config.Full { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Mnm.Config.Full {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse { try await self.contract.accounts.mnm.config.full.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Mnm {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Mnm {
    public var rules: Cloudflare.Path.Account.Mnm.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Mnm.Rules {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse { try await self.contract.accounts.mnm.rules.list(accountId: self.accountId) }

    public func create(
        name: String,
        prefixes: [String],
        type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.TypeValue,
        automaticAdvertisement: Bool? = nil,
        bandwidthThreshold: Double? = nil,
        duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.Duration? = nil,
        packetThreshold: Double? = nil,
        prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.PrefixMatch? = nil,
        zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.ZscoreSensitivity? = nil,
        zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Create.ZscoreTarget? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse {
        try await self.contract.accounts.mnm.rules.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Mnm.Rules.Request.Create(
                name: name,
                prefixes: prefixes,
                type: type,
                automaticAdvertisement: automaticAdvertisement,
                bandwidthThreshold: bandwidthThreshold,
                duration: duration,
                packetThreshold: packetThreshold,
                prefixMatch: prefixMatch,
                zscoreSensitivity: zscoreSensitivity,
                zscoreTarget: zscoreTarget
            )
        )
    }

    public func replace(
        name: String,
        prefixes: [String],
        type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.TypeValue,
        automaticAdvertisement: Bool? = nil,
        bandwidthThreshold: Double? = nil,
        duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.Duration? = nil,
        packetThreshold: Double? = nil,
        prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.PrefixMatch? = nil,
        zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.ZscoreSensitivity? = nil,
        zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace.ZscoreTarget? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse {
        try await self.contract.accounts.mnm.rules.replace(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Mnm.Rules.Request.Replace(
                name: name,
                prefixes: prefixes,
                type: type,
                automaticAdvertisement: automaticAdvertisement,
                bandwidthThreshold: bandwidthThreshold,
                duration: duration,
                packetThreshold: packetThreshold,
                prefixMatch: prefixMatch,
                zscoreSensitivity: zscoreSensitivity,
                zscoreTarget: zscoreTarget
            )
        )
    }
}

extension Cloudflare.Path.Account.Mnm.Rules {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Mnm.Rules {
    public var bulk: Cloudflare.Path.Account.Mnm.Rules.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Mnm.Rules.Bulk {
    public func create(_ request: [Cloudflare.MagicVisibilityMnmMnmRuleCreate?]) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse {
        try await self.contract.accounts.mnm.rules.bulk.create(accountId: self.accountId, request)
    }

    public func replace(_ request: [Cloudflare.MagicVisibilityMnmMnmRuleCreate?]) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse {
        try await self.contract.accounts.mnm.rules.bulk.replace(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Mnm {
    public struct VpcFlows: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Mnm {
    public var vpcFlows: Cloudflare.Path.Account.Mnm.VpcFlows { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Mnm.VpcFlows {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Mnm.VpcFlows {
    public var token: Cloudflare.Path.Account.Mnm.VpcFlows.Token { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Mnm.VpcFlows.Token {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmVpcFlowsSingleResponse {
        try await self.contract.accounts.mnm.vpcFlows.token.create(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Mnm {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Mnm {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Mnm.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Mnm.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse {
        try await self.contract.accounts.mnm.rules.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func update(
        name: String,
        prefixes: [String],
        type: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.TypeValue,
        automaticAdvertisement: Bool? = nil,
        bandwidthThreshold: Double? = nil,
        duration: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.Duration? = nil,
        packetThreshold: Double? = nil,
        prefixMatch: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.PrefixMatch? = nil,
        zscoreSensitivity: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.ZscoreSensitivity? = nil,
        zscoreTarget: CloudflareContracts23.Accounts.Mnm.Rules.Request.Update.ZscoreTarget? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse {
        try await self.contract.accounts.mnm.rules.update(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts23.Accounts.Mnm.Rules.Request.Update(
                name: name,
                prefixes: prefixes,
                type: type,
                automaticAdvertisement: automaticAdvertisement,
                bandwidthThreshold: bandwidthThreshold,
                duration: duration,
                packetThreshold: packetThreshold,
                prefixMatch: prefixMatch,
                zscoreSensitivity: zscoreSensitivity,
                zscoreTarget: zscoreTarget
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesSingleResponse {
        try await self.contract.accounts.mnm.rules.delete(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account.Mnm.Rule {
    public struct Advertisement: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Mnm.Rule {
    public var advertisement: Cloudflare.Path.Account.Mnm.Rule.Advertisement { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Mnm.Rule.Advertisement {
    public func update() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRuleAdvertisementSingleResponse {
        try await self.contract.accounts.mnm.rules.advertisement.update(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account {
    public struct Monetization: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var monetization: Cloudflare.Path.Account.Monetization { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Monetization {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationEligibilityResponse { try await self.contract.accounts.monetization.get(accountId: self.accountId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse {
        try await self.contract.accounts.monetization.create(accountId: self.accountId, CloudflareContracts23.Accounts.Monetization.Request.Create())
    }
}

extension Cloudflare.Path.Account {
    public struct Moq: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var moq: Cloudflare.Path.Account.Moq { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Moq {
    public struct Relays: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Moq {
    public var relays: Cloudflare.Path.Account.Moq.Relays { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Moq.Relays {
    public func list(
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        asc: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.List {
        try await self.contract.accounts.moq.relays.list(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Moq.Relays.Request.ListQuery(createdBefore: createdBefore, createdAfter: createdAfter, perPage: perPage, asc: asc)
        )
    }

    public func create(name: String) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.Create {
        try await self.contract.accounts.moq.relays.create(accountId: self.accountId, CloudflareContracts23.Accounts.Moq.Relays.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Moq {
    public struct Relay: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let relayId: String
    }
}

extension Cloudflare.Path.Account.Moq {
    public func relay(_ relayId: String) -> Cloudflare.Path.Account.Moq.Relay { .init(contract: contract, accountId: accountId, relayId: relayId) }
}

extension Cloudflare.Path.Account.Moq.Relay {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.Get {
        try await self.contract.accounts.moq.relays.get(accountId: self.accountId, relayId: self.relayId)
    }

    public func replace(
        config: CloudflareContracts23.Accounts.Moq.Relays.Request.Replace.Config? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.Replace {
        try await self.contract.accounts.moq.relays.replace(accountId: self.accountId, relayId: self.relayId, CloudflareContracts23.Accounts.Moq.Relays.Request.Replace(config: config, name: name))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.Delete {
        try await self.contract.accounts.moq.relays.delete(accountId: self.accountId, relayId: self.relayId)
    }
}

extension Cloudflare.Path.Account.Moq.Relay {
    public struct Tokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let relayId: String
    }
}

extension Cloudflare.Path.Account.Moq.Relay {
    public var tokens: Cloudflare.Path.Account.Moq.Relay.Tokens { .init(contract: contract, accountId: accountId, relayId: relayId) }
}

extension Cloudflare.Path.Account.Moq.Relay.Tokens {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply.Get {
        try await self.contract.accounts.moq.relays.tokens.get(accountId: self.accountId, relayId: self.relayId)
    }

    public func create(
        operations: [CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request.Create.Operations],
        expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        label: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Tokens.Reply.Create {
        try await self.contract.accounts.moq.relays.tokens.create(
            accountId: self.accountId,
            relayId: self.relayId,
            CloudflareContracts23.Accounts.Moq.Relays.Tokens.Request.Create(operations: operations, expires: expires, label: label)
        )
    }
}

extension Cloudflare.Path.Account.Moq.Relay {
    public struct Jti: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let relayId: String
        package let jti: String
    }
}

extension Cloudflare.Path.Account.Moq.Relay {
    public func jti(_ jti: String) -> Cloudflare.Path.Account.Moq.Relay.Jti { .init(contract: contract, accountId: accountId, relayId: relayId, jti: jti) }
}

extension Cloudflare.Path.Account.Moq.Relay.Jti {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MoqApiResponseCommon {
        try await self.contract.accounts.moq.relays.tokens.delete(accountId: self.accountId, relayId: self.relayId, jti: self.jti)
    }
}

extension Cloudflare.Path.Account {
    public struct MtlsCertificates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var mtlsCertificates: Cloudflare.Path.Account.MtlsCertificates { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.MtlsCertificates {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        type: Cloudflare.Joined<CloudflareContracts23.Accounts.MtlsCertificates.Request.ListQuery.TypeValue>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection5 {
        try await self.contract.accounts.mtlsCertificates.list(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.MtlsCertificates.Request.ListQuery(page: page, perPage: perPage, limit: limit, offset: offset, type: type)
        )
    }

    public func create(
        ca: Bool,
        certificates: String,
        geoKeyPolicy: Cloudflare.TlsCertificatesAndHostnamesGeoKeyPolicy? = nil,
        name: String? = nil,
        privateKey: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSinglePost {
        try await self.contract.accounts.mtlsCertificates.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.MtlsCertificates.Request.Create(ca: ca, certificates: certificates, geoKeyPolicy: geoKeyPolicy, name: name, privateKey: privateKey)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Networkquality: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var networkquality: Cloudflare.Path.Account.Networkquality { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Networkquality {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Networkquality {
    public var settings: Cloudflare.Path.Account.Networkquality.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Networkquality.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.NetworkqualitySettingsSuccess { try await self.contract.accounts.networkquality.settings.get(accountId: self.accountId) }

    public func replace(enabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.NetworkqualitySettingsSuccess {
        try await self.contract.accounts.networkquality.settings.replace(accountId: self.accountId, CloudflareContracts23.Accounts.Networkquality.Settings.Request.Replace(enabled: enabled))
    }
}

extension Cloudflare.Path.Account.Networkquality {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Networkquality {
    public var token: Cloudflare.Path.Account.Networkquality.Token { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Networkquality.Token {
    public func create(
        bytes: Int64,
        eyeballId: String,
        sourceIps: [CloudflareContracts23.Accounts.Networkquality.Token.Request.Create.SourceIps]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.NetworkqualityTokenSuccess {
        try await self.contract.accounts.networkquality.token.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.Networkquality.Token.Request.Create(bytes: bytes, eyeballId: eyeballId, sourceIps: sourceIps)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct OauthClients: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var oauthClients: Cloudflare.Path.Account.OauthClients { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.OauthClients {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionOauthClientResponse { try await self.contract.accounts.oauthClients.list(accountId: self.accountId) }

    public func create(
        clientName: String,
        grantTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Create.GrantTypes],
        redirectUris: [String],
        responseTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Create.ResponseTypes],
        scopes: [String],
        tokenEndpointAuthMethod: CloudflareContracts23.Accounts.OauthClients.Request.Create.TokenEndpointAuthMethod,
        allowedCorsOrigins: [String]? = nil,
        clientUri: String? = nil,
        logoUri: String? = nil,
        optionalScopes: [String]? = nil,
        policyUri: String? = nil,
        postLogoutRedirectUris: [String]? = nil,
        tosUri: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleOauthClientCreateResponse {
        try await self.contract.accounts.oauthClients.create(
            accountId: self.accountId,
            CloudflareContracts23.Accounts.OauthClients.Request.Create(
                clientName: clientName,
                grantTypes: grantTypes,
                redirectUris: redirectUris,
                responseTypes: responseTypes,
                scopes: scopes,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                allowedCorsOrigins: allowedCorsOrigins,
                clientUri: clientUri,
                logoUri: logoUri,
                optionalScopes: optionalScopes,
                policyUri: policyUri,
                postLogoutRedirectUris: postLogoutRedirectUris,
                tosUri: tosUri
            )
        )
    }
}
