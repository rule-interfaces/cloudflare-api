public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_19
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Cloudflare.Path.Account {
    public struct EventSubscriptions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var eventSubscriptions: Cloudflare.Path.Account.EventSubscriptions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EventSubscriptions {
    public struct Subscriptions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EventSubscriptions {
    public var subscriptions: Cloudflare.Path.Account.EventSubscriptions.Subscriptions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EventSubscriptions.Subscriptions {
    public func list(
        queueId: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.List {
        try await self.contract.accounts.eventSubscriptions.subscriptions.list(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.ListQuery(queueId: queueId, page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(
        destination: Cloudflare.MqEventDestinationQueue? = nil,
        enabled: Bool? = nil,
        events: [String]? = nil,
        name: String? = nil,
        source: Cloudflare.MqEventSource? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Create {
        try await self.contract.accounts.eventSubscriptions.subscriptions.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.Create(destination: destination, enabled: enabled, events: events, name: name, source: source)
        )
    }
}

extension Cloudflare.Path.Account.EventSubscriptions {
    public struct Subscription: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let subscriptionId: String
    }
}

extension Cloudflare.Path.Account.EventSubscriptions {
    public func subscription(_ subscriptionId: String) -> Cloudflare.Path.Account.EventSubscriptions.Subscription { .init(contract: contract, accountId: accountId, subscriptionId: subscriptionId) }
}

extension Cloudflare.Path.Account.EventSubscriptions.Subscription {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Get {
        try await self.contract.accounts.eventSubscriptions.subscriptions.get(accountId: self.accountId, subscriptionId: self.subscriptionId)
    }

    public func update(
        destination: Cloudflare.MqEventDestinationQueue? = nil,
        enabled: Bool? = nil,
        events: [String]? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Update {
        try await self.contract.accounts.eventSubscriptions.subscriptions.update(
            accountId: self.accountId,
            subscriptionId: self.subscriptionId,
            CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Request.Update(destination: destination, enabled: enabled, events: events, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventSubscriptions.Subscriptions.Reply.Delete {
        try await self.contract.accounts.eventSubscriptions.subscriptions.delete(accountId: self.accountId, subscriptionId: self.subscriptionId)
    }
}

extension Cloudflare.Path.Account {
    public struct FieldExtractors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var fieldExtractors: Cloudflare.Path.Account.FieldExtractors { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account {
    public struct Firewall: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var firewall: Cloudflare.Path.Account.Firewall { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Firewall {
    public struct AccessRules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Firewall {
    public var accessRules: Cloudflare.Path.Account.Firewall.AccessRules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Firewall.AccessRules {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Firewall.AccessRules {
    public var rules: Cloudflare.Path.Account.Firewall.AccessRules.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Firewall.AccessRules.Rules {
    public func list(
        mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Mode? = nil,
        configurationTarget: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.ConfigurationTarget? = nil,
        configurationValue: String? = nil,
        notes: String? = nil,
        match: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Match? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseCollection {
        try await self.contract.accounts.firewall.accessRules.rules.list(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.ListQuery(
                mode: mode,
                configurationTarget: configurationTarget,
                configurationValue: configurationValue,
                notes: notes,
                match: match,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction
            )
        )
    }

    public func create(
        configuration: Cloudflare.FirewallConfiguration,
        mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Create.Mode,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle {
        try await self.contract.accounts.firewall.accessRules.rules.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Create(configuration: configuration, mode: mode, notes: notes)
        )
    }
}

extension Cloudflare.Path.Account.Firewall.AccessRules {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Firewall.AccessRules {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Firewall.AccessRules.Rule { .init(contract: contract, accountId: accountId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Firewall.AccessRules.Rule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle {
        try await self.contract.accounts.firewall.accessRules.rules.get(accountId: self.accountId, ruleId: self.ruleId)
    }

    public func update(
        allowedModes: [CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.AllowedModes],
        configuration: Cloudflare.FirewallConfiguration,
        id: String,
        mode: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Mode,
        scope: CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update.Scope,
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FirewallResponseSingle {
        try await self.contract.accounts.firewall.accessRules.rules.update(
            accountId: self.accountId,
            ruleId: self.ruleId,
            CloudflareContracts19.Accounts.Firewall.AccessRules.Rules.Request.Update(
                allowedModes: allowedModes,
                configuration: configuration,
                id: id,
                mode: mode,
                scope: scope,
                createdOn: createdOn,
                modifiedOn: modifiedOn,
                notes: notes
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.FirewallApiResponseSingleId {
        try await self.contract.accounts.firewall.accessRules.rules.delete(accountId: self.accountId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path.Account.Firewall {
    public struct PayloadLogging: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Firewall {
    public var payloadLogging: Cloudflare.Path.Account.Firewall.PayloadLogging { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Firewall.PayloadLogging {
    public struct Key: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Firewall.PayloadLogging {
    public var key: Cloudflare.Path.Account.Firewall.PayloadLogging.Key { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Firewall.PayloadLogging.Key {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
        try await self.contract.accounts.firewall.payloadLogging.key.get(accountId: self.accountId)
    }

    public func replace(publicKey: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
        try await self.contract.accounts.firewall.payloadLogging.key.replace(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Firewall.PayloadLogging.Key.Request.Replace(publicKey: publicKey)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.FirewallPayloadLoggingKeyResponseSingle {
        try await self.contract.accounts.firewall.payloadLogging.key.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account {
    public struct Flagship: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var flagship: Cloudflare.Path.Account.Flagship { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Flagship {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Flagship {
    public var apps: Cloudflare.Path.Account.Flagship.Apps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Flagship.Apps {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Reply.List { try await self.contract.accounts.flagship.apps.list(accountId: self.accountId) }

    public func create(name: String) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateAppReply {
        try await self.contract.accounts.flagship.apps.create(accountId: self.accountId, CloudflareContracts19.Accounts.Flagship.Apps.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Flagship {
    public struct App: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Flagship {
    public func app(_ appId: String) -> Cloudflare.Path.Account.Flagship.App { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Flagship.App {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateAppReply { try await self.contract.accounts.flagship.apps.get(accountId: self.accountId, appId: self.appId) }

    public func replace(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateAppReply {
        try await self.contract.accounts.flagship.apps.replace(accountId: self.accountId, appId: self.appId, CloudflareContracts19.Accounts.Flagship.Apps.Request.Replace(name: name))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Reply.Delete {
        try await self.contract.accounts.flagship.apps.delete(accountId: self.accountId, appId: self.appId)
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public struct Definitions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public var definitions: Cloudflare.Path.Account.Flagship.App.Definitions { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Flagship.App.Definitions {
    public func get(flagConfigEtag: String? = nil, ifNoneMatch: String? = nil, flagshipEventStream: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipFlagDefinitions {
        try await self.contract.accounts.flagship.apps.definitions.get(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetQuery(flagConfigEtag: flagConfigEtag),
            CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetHeaders(ifNoneMatch: ifNoneMatch, flagshipEventStream: flagshipEventStream)
        ).body
    }

    public func getReply(
        flagConfigEtag: String? = nil,
        ifNoneMatch: String? = nil,
        flagshipEventStream: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Reply.GetHeaders, Cloudflare.FlagshipFlagDefinitions> {
        try await self.contract.accounts.flagship.apps.definitions.get(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetQuery(flagConfigEtag: flagConfigEtag),
            CloudflareContracts19.Accounts.Flagship.Apps.Definitions.Request.GetHeaders(ifNoneMatch: ifNoneMatch, flagshipEventStream: flagshipEventStream)
        )
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public struct Evaluate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public var evaluate: Cloudflare.Path.Account.Flagship.App.Evaluate { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Flagship.App.Evaluate {
    public func get(flagKey: String, targetingKey: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipEvaluationResult {
        try await self.contract.accounts.flagship.apps.evaluate.get(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Request.GetQuery(flagKey: flagKey, targetingKey: targetingKey)
        )
    }

    public func create(flagKey: String, context: [String: Cloudflare.FlagshipJsonValue]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipEvaluationResult {
        try await self.contract.accounts.flagship.apps.evaluate.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts19.Accounts.Flagship.Apps.Evaluate.Request.Create(flagKey: flagKey, context: context)
        )
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public struct Flags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public var flags: Cloudflare.Path.Account.Flagship.App.Flags { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Flagship.App.Flags {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply.List {
        try await self.contract.accounts.flagship.apps.flags.list(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.ListQuery(limit: limit, cursor: cursor)
        )
    }

    public func create(
        defaultVariation: String,
        enabled: Bool,
        key: String,
        rules: [Cloudflare.FlagshipRule],
        variations: [String: Cloudflare.FlagshipJsonValue],
        description: String? = nil,
        metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.Metadata]? = nil,
        public: Bool? = nil,
        type: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateFlagReply {
        try await self.contract.accounts.flagship.apps.flags.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Create(
                defaultVariation: defaultVariation,
                enabled: enabled,
                key: key,
                rules: rules,
                variations: variations,
                description: description,
                metadata: metadata,
                public: `public`,
                type: type
            )
        )
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public struct Ofrep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public var ofrep: Cloudflare.Path.Account.Flagship.App.Ofrep { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep {
    public struct V1: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep {
    public var v1: Cloudflare.Path.Account.Flagship.App.Ofrep.V1 { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep.V1 {
    public struct Evaluate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep.V1 {
    public var evaluate: Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate {
    public struct Flags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate {
    public var flags: Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate.Flags { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate.Flags {
    public func create(
        flagConfigEtag: String? = nil,
        context: [String: Cloudflare.FlagshipJsonValue]? = nil,
        ifNoneMatch: String? = nil,
        flagshipEventStream: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipOfrepBulkEvaluationResponse {
        try await self.contract.accounts.flagship.apps.ofrep.v1.evaluate.flags.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateQuery(flagConfigEtag: flagConfigEtag),
            CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateHeaders(ifNoneMatch: ifNoneMatch, flagshipEventStream: flagshipEventStream),
            CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.Create(context: context)
        ).body
    }

    public func createReply(
        flagConfigEtag: String? = nil,
        context: [String: Cloudflare.FlagshipJsonValue]? = nil,
        ifNoneMatch: String? = nil,
        flagshipEventStream: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Reply.CreateHeaders, Cloudflare.FlagshipOfrepBulkEvaluationResponse> {
        try await self.contract.accounts.flagship.apps.ofrep.v1.evaluate.flags.create(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateQuery(flagConfigEtag: flagConfigEtag),
            CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.CreateHeaders(ifNoneMatch: ifNoneMatch, flagshipEventStream: flagshipEventStream),
            CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.Create(context: context)
        )
    }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate {
    public struct FlagKey: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let flagKey: String
    }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate {
    public func flagKey(_ flagKey: String) -> Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate.FlagKey { .init(contract: contract, accountId: accountId, appId: appId, flagKey: flagKey) }
}

extension Cloudflare.Path.Account.Flagship.App.Ofrep.V1.Evaluate.FlagKey {
    public func update(context: [String: Cloudflare.FlagshipJsonValue]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipOfrepEvaluationSuccess {
        try await self.contract.accounts.flagship.apps.ofrep.v1.evaluate.flags.update(
            accountId: self.accountId,
            appId: self.appId,
            flagKey: self.flagKey,
            CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate.Flags.Request.Update(context: context)
        )
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public struct FlagKey: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let flagKey: String
    }
}

extension Cloudflare.Path.Account.Flagship.App {
    public func flagKey(_ flagKey: String) -> Cloudflare.Path.Account.Flagship.App.FlagKey { .init(contract: contract, accountId: accountId, appId: appId, flagKey: flagKey) }
}

extension Cloudflare.Path.Account.Flagship.App.FlagKey {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateFlagReply {
        try await self.contract.accounts.flagship.apps.flags.get(accountId: self.accountId, appId: self.appId, flagKey: self.flagKey)
    }

    public func replace(
        defaultVariation: String,
        enabled: Bool,
        key: String,
        rules: [Cloudflare.FlagshipRule],
        variations: [String: Cloudflare.FlagshipJsonValue],
        description: String? = nil,
        metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.Metadata]? = nil,
        public: Bool? = nil,
        type: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateFlagReply {
        try await self.contract.accounts.flagship.apps.flags.replace(
            accountId: self.accountId,
            appId: self.appId,
            flagKey: self.flagKey,
            CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Replace(
                defaultVariation: defaultVariation,
                enabled: enabled,
                key: key,
                rules: rules,
                variations: variations,
                description: description,
                metadata: metadata,
                public: `public`,
                type: type
            )
        )
    }

    public func update(
        defaultVariation: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        metadata: [String: CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Update.Metadata]? = nil,
        public: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateFlagReply {
        try await self.contract.accounts.flagship.apps.flags.update(
            accountId: self.accountId,
            appId: self.appId,
            flagKey: self.flagKey,
            CloudflareContracts19.Accounts.Flagship.Apps.Flags.Request.Update(defaultVariation: defaultVariation, description: description, enabled: enabled, metadata: metadata, public: `public`)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Flags.Reply.Delete {
        try await self.contract.accounts.flagship.apps.flags.delete(accountId: self.accountId, appId: self.appId, flagKey: self.flagKey)
    }
}
