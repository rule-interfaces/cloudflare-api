public import Cloudflare_Calls_1
public import Cloudflare_Contracts_10
public import Cloudflare_Contracts_44
public import Cloudflare_Contracts_47
public import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.User.LoadBalancers.Pool {
    public struct References: Sendable {
        package let contract: CloudflareContracts.API
        package let poolId: String
    }
}

extension Cloudflare.Path.User.LoadBalancers.Pool {
    public var references: Cloudflare.Path.User.LoadBalancers.Pool.References { .init(contract: contract, poolId: poolId) }
}

extension Cloudflare.Path.User.LoadBalancers.Pool.References {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPoolsReferencesResponse { try await self.contract.user.loadBalancers.pools.references.list(poolId: self.poolId) }
}

extension Cloudflare.Path.User.LoadBalancers {
    public struct PreviewStep: Sendable {
        package let contract: CloudflareContracts.API
        package let previewId: String
    }
}

extension Cloudflare.Path.User.LoadBalancers {
    public func preview(_ previewId: String) -> Cloudflare.Path.User.LoadBalancers.PreviewStep { .init(contract: contract, previewId: previewId) }
}

extension Cloudflare.Path.User.LoadBalancers.PreviewStep {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResultResponse { try await self.contract.user.loadBalancers.preview.get(previewId: self.previewId) }
}

extension Cloudflare.Path.User {
    public struct LoadBalancingAnalytics: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var loadBalancingAnalytics: Cloudflare.Path.User.LoadBalancingAnalytics { .init(contract: contract) }
}

extension Cloudflare.Path.User.LoadBalancingAnalytics {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.LoadBalancingAnalytics {
    public var events: Cloudflare.Path.User.LoadBalancingAnalytics.Events { .init(contract: contract) }
}

extension Cloudflare.Path.User.LoadBalancingAnalytics.Events {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        poolName: String? = nil,
        originHealthy: Bool? = nil,
        poolId: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        originName: String? = nil,
        poolHealthy: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingComponentsSchemasResponseCollection {
        try await self.contract.user.loadBalancingAnalytics.events.list(
            CloudflareContracts44.User.LoadBalancingAnalytics.Events.Request.ListQuery(
                page: page,
                perPage: perPage,
                until: until,
                poolName: poolName,
                originHealthy: originHealthy,
                poolId: poolId,
                since: since,
                originName: originName,
                poolHealthy: poolHealthy
            )
        )
    }
}

extension Cloudflare.Path.User {
    public struct Memberships: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var memberships: Cloudflare.Path.User.Memberships { .init(contract: contract) }
}

extension Cloudflare.Path.User {
    public struct Organizations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var organizations: Cloudflare.Path.User.Organizations { .init(contract: contract) }
}

extension Cloudflare.Path.User.Organizations {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        name: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts44.User.Organizations.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts44.User.Organizations.Request.ListQuery.Direction? = nil,
        match: CloudflareContracts44.User.Organizations.Request.ListQuery.Match? = nil,
        status: CloudflareContracts44.User.Organizations.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionOrganizationResponse {
        try await self.contract.user.organizations.list(
            CloudflareContracts44.User.Organizations.Request.ListQuery(name: name, page: page, perPage: perPage, order: order, direction: direction, match: match, status: status)
        )
    }
}

extension Cloudflare.Path.User {
    public struct SpectrumAnalytics: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var spectrumAnalytics: Cloudflare.Path.User.SpectrumAnalytics { .init(contract: contract) }
}

extension Cloudflare.Path.User.SpectrumAnalytics {
    public struct Zones: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.SpectrumAnalytics {
    public var zones: Cloudflare.Path.User.SpectrumAnalytics.Zones { .init(contract: contract) }
}

extension Cloudflare.Path.User.SpectrumAnalytics.Zones {
    public struct Report: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.SpectrumAnalytics.Zones {
    public var report: Cloudflare.Path.User.SpectrumAnalytics.Zones.Report { .init(contract: contract) }
}

extension Cloudflare.Path.User.SpectrumAnalytics.Zones.Report {
    public func list(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        cdnTraffic: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SpectrumAnalyticsZonesReportResponse {
        try await self.contract.user.spectrumAnalytics.zones.report.list(
            CloudflareContracts44.User.SpectrumAnalytics.Zones.Report.Request.ListQuery(since: since, until: until, cdnTraffic: cdnTraffic)
        )
    }
}

extension Cloudflare.Path.User {
    public struct Subscriptions: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var subscriptions: Cloudflare.Path.User.Subscriptions { .init(contract: contract) }
}

extension Cloudflare.Path.User.Subscriptions {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsUserSubscriptionResponseCollection {
        try await self.contract.user.subscriptions.list(CloudflareContracts44.User.Subscriptions.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        app: CloudflareContracts44.User.Subscriptions.Request.Create.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts44.User.Subscriptions.Request.Create.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts44.User.Subscriptions.Request.Create.State? = nil,
        zone: CloudflareContracts44.User.Subscriptions.Request.Create.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsUserSubscriptionResponseSingle {
        try await self.contract.user.subscriptions.create(
            CloudflareContracts44.User.Subscriptions.Request.Create(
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

extension Cloudflare.Path.User {
    public struct Tenants: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var tenants: Cloudflare.Path.User.Tenants { .init(contract: contract) }
}

extension Cloudflare.Path.User.Tenants {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts44.User.Tenants.Reply.List { try await self.contract.user.tenants.list() }
}

extension Cloudflare.Path.User {
    public struct Tokens: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User {
    public var tokens: Cloudflare.Path.User.Tokens { .init(contract: contract) }
}

extension Cloudflare.Path.User.Tokens {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts44.User.Tokens.Request.ListQuery.Direction? = nil,
        includeExpired: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionTokensResponse {
        try await self.contract.user.tokens.list(CloudflareContracts44.User.Tokens.Request.ListQuery(page: page, perPage: perPage, direction: direction, includeExpired: includeExpired))
    }

    public func create(
        name: String,
        policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources],
        condition: Cloudflare.IamCondition? = nil,
        expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenCreateResponse {
        try await self.contract.user.tokens.create(CloudflareContracts44.User.Tokens.Request.Create(name: name, policies: policies, condition: condition, expiresOn: expiresOn, notBefore: notBefore))
    }
}

extension Cloudflare.Path.User.Tokens {
    public struct PermissionGroups: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.Tokens {
    public var permissionGroups: Cloudflare.Path.User.Tokens.PermissionGroups { .init(contract: contract) }
}

extension Cloudflare.Path.User.Tokens.PermissionGroups {
    public func list(name: String? = nil, scope: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IamPermissionsGroupResponseCollection {
        try await self.contract.user.tokens.permissionGroups.list(CloudflareContracts44.User.Tokens.PermissionGroups.Request.ListQuery(name: name, scope: scope))
    }
}

extension Cloudflare.Path.User.Tokens {
    public struct Verify: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.User.Tokens {
    public var verify: Cloudflare.Path.User.Tokens.Verify { .init(contract: contract) }
}

extension Cloudflare.Path.User.Tokens.Verify {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamTokenVerifyResponseSingleSegment { try await self.contract.user.tokens.verify.get() }
}

extension Cloudflare.Path.User {
    public struct Invite: Sendable {
        package let contract: CloudflareContracts.API
        package let inviteId: String
    }
}

extension Cloudflare.Path.User {
    public func invite(_ inviteId: String) -> Cloudflare.Path.User.Invite { .init(contract: contract, inviteId: inviteId) }
}

extension Cloudflare.Path.User.Invite {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleInviteResponse { try await self.contract.user.invites.get(inviteId: self.inviteId) }

    public func update(status: CloudflareContracts44.User.Invites.Request.Update.Status) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleInviteResponse {
        try await self.contract.user.invites.update(inviteId: self.inviteId, CloudflareContracts44.User.Invites.Request.Update(status: status))
    }
}

extension Cloudflare.Path.User {
    public struct Membership: Sendable {
        package let contract: CloudflareContracts.API
        package let membershipId: String
    }
}

extension Cloudflare.Path.User {
    public func membership(_ membershipId: String) -> Cloudflare.Path.User.Membership { .init(contract: contract, membershipId: membershipId) }
}

extension Cloudflare.Path.User.Membership {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMembershipResponseWithPolicies { try await self.contract.user.memberships.get(membershipId: self.membershipId) }
}

extension Cloudflare.Path.User {
    public struct Organization: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.User {
    public func organization(_ organizationId: String) -> Cloudflare.Path.User.Organization { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.User.Organization {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleOrganizationResponse { try await self.contract.user.organizations.get(organizationId: self.organizationId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts44.User.Organizations.Reply.Delete {
        try await self.contract.user.organizations.delete(organizationId: self.organizationId)
    }
}

extension Cloudflare.Path.User {
    public struct Subscription: Sendable {
        package let contract: CloudflareContracts.API
        package let identifier: String
    }
}

extension Cloudflare.Path.User {
    public func subscription(_ identifier: String) -> Cloudflare.Path.User.Subscription { .init(contract: contract, identifier: identifier) }
}

extension Cloudflare.Path.User.Subscription {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseSingle { try await self.contract.user.subscriptions.get(identifier: self.identifier) }

    public func replace(
        app: CloudflareContracts44.User.Subscriptions.Request.Replace.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts44.User.Subscriptions.Request.Replace.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts44.User.Subscriptions.Request.Replace.State? = nil,
        zone: CloudflareContracts44.User.Subscriptions.Request.Replace.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsUserSubscriptionResponseSingle {
        try await self.contract.user.subscriptions.replace(
            identifier: self.identifier,
            CloudflareContracts44.User.Subscriptions.Request.Replace(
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

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.Result43 { try await self.contract.user.subscriptions.delete(identifier: self.identifier) }
}

extension Cloudflare.Path.User {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let tokenId: String
    }
}

extension Cloudflare.Path.User {
    public func token(_ tokenId: String) -> Cloudflare.Path.User.Token { .init(contract: contract, tokenId: tokenId) }
}

extension Cloudflare.Path.User.Token {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenResponse { try await self.contract.user.tokens.get(tokenId: self.tokenId) }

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
        status: CloudflareContracts44.User.Tokens.Request.Replace.Status? = nil,
        tokenPrefix: String? = nil,
        tokenSuffix: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenResponse {
        try await self.contract.user.tokens.replace(
            tokenId: self.tokenId,
            CloudflareContracts44.User.Tokens.Request.Replace(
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

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId { try await self.contract.user.tokens.delete(tokenId: self.tokenId) }
}

extension Cloudflare.Path.User.Token {
    public struct Value: Sendable {
        package let contract: CloudflareContracts.API
        package let tokenId: String
    }
}

extension Cloudflare.Path.User.Token {
    public var value: Cloudflare.Path.User.Token.Value { .init(contract: contract, tokenId: tokenId) }
}

extension Cloudflare.Path.User.Token.Value {
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleValue { try await self.contract.user.tokens.value.replace(tokenId: self.tokenId) }
}

extension Cloudflare.Path {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var versions: Cloudflare.Path.Versions { .init(contract: contract) }
}

extension Cloudflare.Path.Versions {
    public struct Calendar: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Versions {
    public var calendar: Cloudflare.Path.Versions.Calendar { .init(contract: contract) }
}

extension Cloudflare.Path.Versions.Calendar {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts44.Versions.Calendar.Reply.List { try await self.contract.versions.calendar.list().body }

    public func listReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts44.Versions.Calendar.Reply.ListHeaders, CloudflareContracts44.Versions.Calendar.Reply.List> {
        try await self.contract.versions.calendar.list()
    }
}

extension Cloudflare.Path {
    public struct Workers: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var workers: Cloudflare.Path.Workers { .init(contract: contract) }
}

extension Cloudflare.Path.Workers {
    public struct Builds: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Workers {
    public var builds: Cloudflare.Path.Workers.Builds { .init(contract: contract) }
}

extension Cloudflare.Path.Workers.Builds {
    public struct DeployHooks: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Workers.Builds {
    public var deployHooks: Cloudflare.Path.Workers.Builds.DeployHooks { .init(contract: contract) }
}

extension Cloudflare.Path.Workers.Builds {
    public struct DeployHook: Sendable {
        package let contract: CloudflareContracts.API
        package let deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Workers.Builds {
    public func deployHook(_ deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Workers.Builds.DeployHook { .init(contract: contract, deployHookUuid: deployHookUuid) }
}

extension Cloudflare.Path.Workers.Builds.DeployHook {
    public func update() async throws(Cloudflare.Failure) -> CloudflareContracts44.Workers.Builds.DeployHooks.Reply.Update {
        try await self.contract.workers.builds.deployHooks.update(deployHookUuid: self.deployHookUuid)
    }
}

extension Cloudflare.Path {
    public struct Zones: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var zones: Cloudflare.Path.Zones { .init(contract: contract) }
}

extension Cloudflare.Path.Zones {
    public func list(
        name: String? = nil,
        status: CloudflareContracts47.Zones.Request.ListQuery.Status? = nil,
        type: Cloudflare.Joined<CloudflareContracts47.Zones.Request.ListQuery.TypeValue>? = nil,
        accountId: String? = nil,
        accountName: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts47.Zones.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts47.Zones.Request.ListQuery.Direction? = nil,
        match: CloudflareContracts47.Zones.Request.ListQuery.Match? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Zones.Reply.List {
        try await self.contract.zones.list(
            CloudflareContracts47.Zones.Request.ListQuery(
                name: name,
                status: status,
                type: type,
                accountId: accountId,
                accountName: accountName,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction,
                match: match
            )
        )
    }

    public func create(
        account: Cloudflare.TenantUnit,
        name: String,
        type: CloudflareContracts47.Zones.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Zones.Reply.Create {
        try await self.contract.zones.create(CloudflareContracts47.Zones.Request.Create(account: account, name: name, type: type))
    }
}

extension Cloudflare.Path {
    public struct Account: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path {
    public func account(_ accountId: String) -> Cloudflare.Path.Account { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleAccount { try await self.contract.accounts.get(accountId: self.accountId) }

    public func replace(
        id: String,
        name: String,
        type: CloudflareContracts48.Accounts.Request.Replace.TypeValue,
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        legacyFlags: CloudflareContracts48.Accounts.Request.Replace.LegacyFlags? = nil,
        managedBy: CloudflareContracts48.Accounts.Request.Replace.ManagedBy? = nil,
        settings: CloudflareContracts48.Accounts.Request.Replace.Settings? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleAccount {
        try await self.contract.accounts.replace(
            accountId: self.accountId,
            CloudflareContracts48.Accounts.Request.Replace(id: id, name: name, type: type, createdOn: createdOn, legacyFlags: legacyFlags, managedBy: managedBy, settings: settings)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId { try await self.contract.accounts.delete(accountId: self.accountId) }

    public func clientSecret() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsClientSecretResponseSingle { try await self.contract.accounts.clientSecret(accountId: self.accountId) }

    public func move(destinationOrganizationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts48.Accounts.Reply.Move {
        try await self.contract.accounts.move(accountId: self.accountId, CloudflareContracts48.Accounts.Request.Move(destinationOrganizationId: destinationOrganizationId))
    }

    public func payInvoice(
        invoiceId: String? = nil,
        paymentMethodId: String? = nil,
        validatePaymentMethod: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsClientSecretResponseSingle {
        try await self.contract.accounts.payInvoice(
            accountId: self.accountId,
            CloudflareContracts48.Accounts.Request.PayInvoice(invoiceId: invoiceId, paymentMethodId: paymentMethodId, validatePaymentMethod: validatePaymentMethod)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct AbuseReports: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var abuseReports: Cloudflare.Path.Account.AbuseReports { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AbuseReports {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        sort: String? = nil,
        search: String? = nil,
        domain: String? = nil,
        createdBefore: String? = nil,
        createdAfter: String? = nil,
        status: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.Status? = nil,
        type: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.TypeValue? = nil,
        mitigationStatus: CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery.MitigationStatus? = nil,
        pendingNotice: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdQuery {
        try await self.contract.accounts.abuseReports.get(
            accountId: self.accountId,
            CloudflareContracts10.Accounts.AbuseReports.Request.GetAccountIdQuery(
                page: page,
                perPage: perPage,
                sort: sort,
                search: search,
                domain: domain,
                createdBefore: createdBefore,
                createdAfter: createdAfter,
                status: status,
                type: type,
                mitigationStatus: mitigationStatus,
                pendingNotice: pendingNotice
            )
        )
    }
}
