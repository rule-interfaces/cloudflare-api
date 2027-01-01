public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_26
public import Cloudflare_Contracts_27
public import Cloudflare_Contracts_28
public import Cloudflare_Contracts_29
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import JSON

extension Cloudflare.Path.Account.Ruleset {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Account.Ruleset {
    public var versions: Cloudflare.Path.Account.Ruleset.Versions { .init(contract: contract, accountId: accountId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Account.Ruleset.Versions {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Versions.Reply.List {
        try await self.contract.accounts.rulesets.versions.list(accountId: self.accountId, rulesetId: self.rulesetId)
    }
}

extension Cloudflare.Path.Account.Ruleset {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Account.Ruleset {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Account.Ruleset.Rule { .init(contract: contract, accountId: accountId, rulesetId: rulesetId, ruleId: ruleId) }
}

extension Cloudflare.Path.Account.Ruleset.Rule {
    public func update(
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        position: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Position? = nil,
        action: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.Action? = nil,
        actionParameters: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update.ActionParameters? = nil,
        categories: [String]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
        expression: String? = nil,
        id: String? = nil,
        logging: Cloudflare.RulesetsRuleLogging? = nil,
        ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
        ref: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Update {
        try await self.contract.accounts.rulesets.rules.update(
            accountId: self.accountId,
            rulesetId: self.rulesetId,
            ruleId: self.ruleId,
            CloudflareContracts26.Accounts.Rulesets.Rules.Request.UpdateQuery(dryRun: dryRun),
            CloudflareContracts26.Accounts.Rulesets.Rules.Request.Update(
                lastUpdated: lastUpdated,
                version: version,
                position: position,
                action: action,
                actionParameters: actionParameters,
                categories: categories,
                description: description,
                enabled: enabled,
                exposedCredentialCheck: exposedCredentialCheck,
                expression: expression,
                id: id,
                logging: logging,
                ratelimit: ratelimit,
                ref: ref
            )
        )
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Delete {
        try await self.contract.accounts.rulesets.rules.delete(
            accountId: self.accountId,
            rulesetId: self.rulesetId,
            ruleId: self.ruleId,
            CloudflareContracts26.Accounts.Rulesets.Rules.Request.DeleteQuery(dryRun: dryRun)
        )
    }
}

extension Cloudflare.Path.Account.Ruleset {
    public struct RulesetVersion: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Account.Ruleset {
    public func rulesetVersion(_ rulesetVersion: String) -> Cloudflare.Path.Account.Ruleset.RulesetVersion {
        .init(contract: contract, accountId: accountId, rulesetId: rulesetId, rulesetVersion: rulesetVersion)
    }
}

extension Cloudflare.Path.Account.Ruleset.RulesetVersion {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Versions.Reply.Get {
        try await self.contract.accounts.rulesets.versions.get(accountId: self.accountId, rulesetId: self.rulesetId, rulesetVersion: self.rulesetVersion)
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.rulesets.versions.delete(
            accountId: self.accountId,
            rulesetId: self.rulesetId,
            rulesetVersion: self.rulesetVersion,
            CloudflareContracts26.Accounts.Rulesets.Versions.Request.DeleteQuery(dryRun: dryRun)
        )
    }
}

extension Cloudflare.Path.Account.Ruleset.RulesetVersion {
    public struct ByTag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Account.Ruleset.RulesetVersion {
    public var byTag: Cloudflare.Path.Account.Ruleset.RulesetVersion.ByTag { .init(contract: contract, accountId: accountId, rulesetId: rulesetId, rulesetVersion: rulesetVersion) }
}

extension Cloudflare.Path.Account.Ruleset.RulesetVersion {
    public struct RuleTag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
        package let rulesetVersion: String
        package let ruleTag: String
    }
}

extension Cloudflare.Path.Account.Ruleset.RulesetVersion {
    public func ruleTag(_ ruleTag: String) -> Cloudflare.Path.Account.Ruleset.RulesetVersion.RuleTag {
        .init(contract: contract, accountId: accountId, rulesetId: rulesetId, rulesetVersion: rulesetVersion, ruleTag: ruleTag)
    }
}

extension Cloudflare.Path.Account.Ruleset.RulesetVersion.RuleTag {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Versions.ByTag.Reply.Get {
        try await self.contract.accounts.rulesets.versions.byTag.get(accountId: self.accountId, rulesetId: self.rulesetId, rulesetVersion: self.rulesetVersion, ruleTag: self.ruleTag)
    }
}

extension Cloudflare.Path.Account {
    public struct Share: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let shareId: String
    }
}

extension Cloudflare.Path.Account {
    public func share(_ shareId: String) -> Cloudflare.Path.Account.Share { .init(contract: contract, accountId: accountId, shareId: shareId) }
}

extension Cloudflare.Path.Account.Share {
    public func get(
        includeResources: Bool? = nil,
        includeRecipientCounts: Bool? = nil,
        includeTagsFrom: CloudflareContracts27.Accounts.Shares.Request.GetQuery.IncludeTagsFrom? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseSingle {
        try await self.contract.accounts.shares.get(
            accountId: self.accountId,
            shareId: self.shareId,
            CloudflareContracts27.Accounts.Shares.Request.GetQuery(includeResources: includeResources, includeRecipientCounts: includeRecipientCounts, includeTagsFrom: includeTagsFrom)
        )
    }

    public func replace(name: String, tags: [String: String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseSingle {
        try await self.contract.accounts.shares.replace(accountId: self.accountId, shareId: self.shareId, CloudflareContracts27.Accounts.Shares.Request.Replace(name: name, tags: tags))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseSingle {
        try await self.contract.accounts.shares.delete(accountId: self.accountId, shareId: self.shareId)
    }
}

extension Cloudflare.Path.Account.Share {
    public struct ExcludedRecipients: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let shareId: String
    }
}

extension Cloudflare.Path.Account.Share {
    public var excludedRecipients: Cloudflare.Path.Account.Share.ExcludedRecipients { .init(contract: contract, accountId: accountId, shareId: shareId) }
}

extension Cloudflare.Path.Account.Share.ExcludedRecipients {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareExcludedRecipientResponseCollection {
        try await self.contract.accounts.shares.excludedRecipients.list(
            accountId: self.accountId,
            shareId: self.shareId,
            CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle {
        try await self.contract.accounts.shares.excludedRecipients.create(
            accountId: self.accountId,
            shareId: self.shareId,
            CloudflareContracts27.Accounts.Shares.ExcludedRecipients.Request.Create(accountId: accountId)
        )
    }

    public func replace(_ request: [Cloudflare.ResourceSharingCreateShareExcludedRecipientRequest]) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.shares.excludedRecipients.replace(accountId: self.accountId, shareId: self.shareId, request)
    }
}

extension Cloudflare.Path.Account.Share {
    public struct Recipients: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let shareId: String
    }
}

extension Cloudflare.Path.Account.Share {
    public var recipients: Cloudflare.Path.Account.Share.Recipients { .init(contract: contract, accountId: accountId, shareId: shareId) }
}

extension Cloudflare.Path.Account.Share.Recipients {
    public func list(includeResources: Bool? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareRecipientResponseCollection {
        try await self.contract.accounts.shares.recipients.list(
            accountId: self.accountId,
            shareId: self.shareId,
            CloudflareContracts27.Accounts.Shares.Recipients.Request.ListQuery(includeResources: includeResources, page: page, perPage: perPage)
        )
    }

    public func create(accountId: String? = nil, recipientAccountId: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareRecipientResponseSingle {
        try await self.contract.accounts.shares.recipients.create(
            accountId: self.accountId,
            shareId: self.shareId,
            CloudflareContracts27.Accounts.Shares.Recipients.Request.Create(accountId: accountId, recipientAccountId: recipientAccountId)
        )
    }

    public func replace(_ request: [Cloudflare.ResourceSharingShareRecipientMutationRequest]) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.shares.recipients.replace(accountId: self.accountId, shareId: self.shareId, request)
    }
}

extension Cloudflare.Path.Account.Share {
    public struct Resources: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let shareId: String
    }
}

extension Cloudflare.Path.Account.Share {
    public var resources: Cloudflare.Path.Account.Share.Resources { .init(contract: contract, accountId: accountId, shareId: shareId) }
}

extension Cloudflare.Path.Account.Share.Resources {
    public func list(
        status: CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.Status? = nil,
        resourceType: CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery.ResourceType? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseCollection {
        try await self.contract.accounts.shares.resources.list(
            accountId: self.accountId,
            shareId: self.shareId,
            CloudflareContracts27.Accounts.Shares.Resources.Request.ListQuery(status: status, resourceType: resourceType, page: page, perPage: perPage)
        )
    }

    public func create(
        meta: JSON,
        resourceAccountId: String,
        resourceId: String,
        resourceType: CloudflareContracts27.Accounts.Shares.Resources.Request.Create.ResourceType
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseSingle {
        try await self.contract.accounts.shares.resources.create(
            accountId: self.accountId,
            shareId: self.shareId,
            CloudflareContracts27.Accounts.Shares.Resources.Request.Create(meta: meta, resourceAccountId: resourceAccountId, resourceId: resourceId, resourceType: resourceType)
        )
    }
}

extension Cloudflare.Path.Account.Share {
    public struct ExcludedRecipient: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let shareId: String
        package let excludedRecipientId: String
    }
}

extension Cloudflare.Path.Account.Share {
    public func excludedRecipient(_ excludedRecipientId: String) -> Cloudflare.Path.Account.Share.ExcludedRecipient {
        .init(contract: contract, accountId: accountId, shareId: shareId, excludedRecipientId: excludedRecipientId)
    }
}

extension Cloudflare.Path.Account.Share.ExcludedRecipient {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle {
        try await self.contract.accounts.shares.excludedRecipients.get(accountId: self.accountId, shareId: self.shareId, excludedRecipientId: self.excludedRecipientId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareExcludedRecipientResponseSingle {
        try await self.contract.accounts.shares.excludedRecipients.delete(accountId: self.accountId, shareId: self.shareId, excludedRecipientId: self.excludedRecipientId)
    }
}

extension Cloudflare.Path.Account.Share {
    public struct Recipient: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let shareId: String
        package let recipientId: String
    }
}

extension Cloudflare.Path.Account.Share {
    public func recipient(_ recipientId: String) -> Cloudflare.Path.Account.Share.Recipient { .init(contract: contract, accountId: accountId, shareId: shareId, recipientId: recipientId) }
}

extension Cloudflare.Path.Account.Share.Recipient {
    public func get(includeResources: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareRecipientResponseSingle {
        try await self.contract.accounts.shares.recipients.get(
            accountId: self.accountId,
            shareId: self.shareId,
            recipientId: self.recipientId,
            CloudflareContracts27.Accounts.Shares.Recipients.Request.GetQuery(includeResources: includeResources)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareRecipientResponseSingle {
        try await self.contract.accounts.shares.recipients.delete(accountId: self.accountId, shareId: self.shareId, recipientId: self.recipientId)
    }
}

extension Cloudflare.Path.Account.Share {
    public struct ShareResource: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let shareId: String
        package let shareResourceId: String
    }
}

extension Cloudflare.Path.Account.Share {
    public func shareResource(_ shareResourceId: String) -> Cloudflare.Path.Account.Share.ShareResource {
        .init(contract: contract, accountId: accountId, shareId: shareId, shareResourceId: shareResourceId)
    }
}

extension Cloudflare.Path.Account.Share.ShareResource {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseSingle {
        try await self.contract.accounts.shares.resources.get(accountId: self.accountId, shareId: self.shareId, shareResourceId: self.shareResourceId)
    }

    public func replace(meta: JSON) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseSingle {
        try await self.contract.accounts.shares.resources.replace(
            accountId: self.accountId,
            shareId: self.shareId,
            shareResourceId: self.shareResourceId,
            CloudflareContracts27.Accounts.Shares.Resources.Request.Replace(meta: meta)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResourceResponseSingle {
        try await self.contract.accounts.shares.resources.delete(accountId: self.accountId, shareId: self.shareId, shareResourceId: self.shareResourceId)
    }
}

extension Cloudflare.Path.Account {
    public struct SsoConnector: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ssoConnectorId: String
    }
}

extension Cloudflare.Path.Account {
    public func ssoConnector(_ ssoConnectorId: String) -> Cloudflare.Path.Account.SsoConnector { .init(contract: contract, accountId: accountId, ssoConnectorId: ssoConnectorId) }
}

extension Cloudflare.Path.Account.SsoConnector {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSsoConnectorResponse {
        try await self.contract.accounts.ssoConnectors.get(accountId: self.accountId, ssoConnectorId: self.ssoConnectorId)
    }

    public func update(enabled: Bool? = nil, useFedrampLanguage: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IamSsoConnectorResponse {
        try await self.contract.accounts.ssoConnectors.update(
            accountId: self.accountId,
            ssoConnectorId: self.ssoConnectorId,
            CloudflareContracts28.Accounts.SsoConnectors.Request.Update(enabled: enabled, useFedrampLanguage: useFedrampLanguage)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId {
        try await self.contract.accounts.ssoConnectors.delete(accountId: self.accountId, ssoConnectorId: self.ssoConnectorId)
    }

    public func beginVerification() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingle {
        try await self.contract.accounts.ssoConnectors.beginVerification(accountId: self.accountId, ssoConnectorId: self.ssoConnectorId)
    }
}

extension Cloudflare.Path.Account {
    public struct Subscription: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let subscriptionIdentifier: String
    }
}

extension Cloudflare.Path.Account {
    public func subscription(_ subscriptionIdentifier: String) -> Cloudflare.Path.Account.Subscription {
        .init(contract: contract, accountId: accountId, subscriptionIdentifier: subscriptionIdentifier)
    }
}

extension Cloudflare.Path.Account.Subscription {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseSingle {
        try await self.contract.accounts.subscriptions.get(accountId: self.accountId, subscriptionIdentifier: self.subscriptionIdentifier)
    }

    public func replace(
        app: CloudflareContracts28.Accounts.Subscriptions.Request.Replace.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts28.Accounts.Subscriptions.Request.Replace.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts28.Accounts.Subscriptions.Request.Replace.State? = nil,
        zone: CloudflareContracts28.Accounts.Subscriptions.Request.Replace.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseSingle {
        try await self.contract.accounts.subscriptions.replace(
            accountId: self.accountId,
            subscriptionIdentifier: self.subscriptionIdentifier,
            CloudflareContracts28.Accounts.Subscriptions.Request.Replace(
                app: app,
                componentValues: componentValues,
                currency: currency,
                currentPeriodEnd: currentPeriodEnd,
                currentPeriodStart: currentPeriodStart,
                frequency: frequency,
                id: id,
                price: price,
                ratePlan: ratePlan,
                state: state,
                zone: zone
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Subscriptions.Reply.Delete {
        try await self.contract.accounts.subscriptions.delete(accountId: self.accountId, subscriptionIdentifier: self.subscriptionIdentifier)
    }
}

extension Cloudflare.Path.Account.Subscription {
    public struct Action: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let subscriptionIdentifier: String
    }
}

extension Cloudflare.Path.Account.Subscription {
    public var action: Cloudflare.Path.Account.Subscription.Action { .init(contract: contract, accountId: accountId, subscriptionIdentifier: subscriptionIdentifier) }
}

extension Cloudflare.Path.Account.Subscription.Action {
    public struct Append: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let subscriptionIdentifier: String
    }
}

extension Cloudflare.Path.Account.Subscription.Action {
    public var append: Cloudflare.Path.Account.Subscription.Action.Append { .init(contract: contract, accountId: accountId, subscriptionIdentifier: subscriptionIdentifier) }
}

extension Cloudflare.Path.Account.Subscription.Action.Append {
    public func create(
        app: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.State? = nil,
        zone: CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseSingle {
        try await self.contract.accounts.subscriptions.action.append.create(
            accountId: self.accountId,
            subscriptionIdentifier: self.subscriptionIdentifier,
            CloudflareContracts28.Accounts.Subscriptions.Action.Append.Request.Create(
                app: app,
                componentValues: componentValues,
                currency: currency,
                currentPeriodEnd: currentPeriodEnd,
                currentPeriodStart: currentPeriodStart,
                frequency: frequency,
                id: id,
                price: price,
                ratePlan: ratePlan,
                state: state,
                zone: zone
            )
        )
    }
}

extension Cloudflare.Path.Account.Subscription {
    public struct CancelReason: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let subscriptionIdentifier: String
    }
}

extension Cloudflare.Path.Account.Subscription {
    public var cancelReason: Cloudflare.Path.Account.Subscription.CancelReason { .init(contract: contract, accountId: accountId, subscriptionIdentifier: subscriptionIdentifier) }
}

extension Cloudflare.Path.Account.Subscription.CancelReason {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsCancelReasonResponseSingle {
        try await self.contract.accounts.subscriptions.cancelReason.get(accountId: self.accountId, subscriptionIdentifier: self.subscriptionIdentifier)
    }

    public func create(other: String? = nil, reasonCode: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsCancelReasonResponseSingle {
        try await self.contract.accounts.subscriptions.cancelReason.create(
            accountId: self.accountId,
            subscriptionIdentifier: self.subscriptionIdentifier,
            CloudflareContracts28.Accounts.Subscriptions.CancelReason.Request.Create(other: other, reasonCode: reasonCode)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tokenId: String
    }
}

extension Cloudflare.Path.Account {
    public func token(_ tokenId: String) -> Cloudflare.Path.Account.Token { .init(contract: contract, accountId: accountId, tokenId: tokenId) }
}

extension Cloudflare.Path.Account.Token {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenResponse { try await self.contract.accounts.tokens.get(accountId: self.accountId, tokenId: self.tokenId) }

    public func replace(
        name: String,
        policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources],
        condition: Cloudflare.IamCondition? = nil,
        creatorEmailAtCreation: String? = nil,
        expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        provisionerId: String? = nil,
        provisionerType: String? = nil,
        status: CloudflareContracts29.Accounts.Tokens.Request.Replace.Status? = nil,
        tokenPrefix: String? = nil,
        tokenSuffix: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenResponse {
        try await self.contract.accounts.tokens.replace(
            accountId: self.accountId,
            tokenId: self.tokenId,
            CloudflareContracts29.Accounts.Tokens.Request.Replace(
                name: name,
                policies: policies,
                condition: condition,
                creatorEmailAtCreation: creatorEmailAtCreation,
                expiresOn: expiresOn,
                id: id,
                issuedOn: issuedOn,
                lastUsedOn: lastUsedOn,
                modifiedOn: modifiedOn,
                notBefore: notBefore,
                provisionerId: provisionerId,
                provisionerType: provisionerType,
                status: status,
                tokenPrefix: tokenPrefix,
                tokenSuffix: tokenSuffix
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId { try await self.contract.accounts.tokens.delete(accountId: self.accountId, tokenId: self.tokenId) }
}
