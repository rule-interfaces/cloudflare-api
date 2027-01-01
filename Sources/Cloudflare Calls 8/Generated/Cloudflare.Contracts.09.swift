public import Cloudflare_Calls_1
public import Cloudflare_Contracts_35
public import Cloudflare_Contracts_43
public import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import Domain
public import IETF_RFC_3339

extension Cloudflare.Path {
    public struct Subscription: Sendable {
        package let contract: CloudflareContracts.API
        package let subscriptionId: String
    }
}

extension Cloudflare.Path {
    public func subscription(_ subscriptionId: String) -> Cloudflare.Path.Subscription { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Cloudflare.Path.Subscription {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2SubscriptionResponse { try await self.contract.subscriptions.get(subscriptionId: self.subscriptionId) }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2SubscriptionIdResponse { try await self.contract.subscriptions.delete(subscriptionId: self.subscriptionId) }

    public func consume(maxRecords: Int64, workerId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2ConsumeResponse {
        try await self.contract.subscriptions.consume(subscriptionId: self.subscriptionId, CloudflareContracts43.Subscriptions.Request.Consume(maxRecords: maxRecords, workerId: workerId))
    }
}

extension Cloudflare.Path.Subscription {
    public struct Batches: Sendable {
        package let contract: CloudflareContracts.API
        package let subscriptionId: String
    }
}

extension Cloudflare.Path.Subscription {
    public var batches: Cloudflare.Path.Subscription.Batches { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Cloudflare.Path.Subscription {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let subscriptionId: String
        package let batchId: String
    }
}

extension Cloudflare.Path.Subscription {
    public func batch(_ batchId: String) -> Cloudflare.Path.Subscription.Batch { .init(contract: contract, subscriptionId: subscriptionId, batchId: batchId) }
}

extension Cloudflare.Path.Subscription.Batch {
    public func ack(workerId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2EmptyResponse {
        try await self.contract.subscriptions.batches.ack(subscriptionId: self.subscriptionId, batchId: self.batchId, CloudflareContracts43.Subscriptions.Batches.Request.Ack(workerId: workerId))
    }

    public func extend(workerId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2ExtendResponse {
        try await self.contract.subscriptions.batches.extend(subscriptionId: self.subscriptionId, batchId: self.batchId, CloudflareContracts43.Subscriptions.Batches.Request.Extend(workerId: workerId))
    }

    public func nack(workerId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudflareK2K2EmptyResponse {
        try await self.contract.subscriptions.batches.nack(subscriptionId: self.subscriptionId, batchId: self.batchId, CloudflareContracts43.Subscriptions.Batches.Request.Nack(workerId: workerId))
    }
}

extension Cloudflare.Path {
    public struct Tenant: Sendable {
        package let contract: CloudflareContracts.API
        package let tenantId: String
    }
}

extension Cloudflare.Path {
    public func tenant(_ tenantId: String) -> Cloudflare.Path.Tenant { .init(contract: contract, tenantId: tenantId) }
}

extension Cloudflare.Path.Tenant {
    public struct Accounts: Sendable {
        package let contract: CloudflareContracts.API
        package let tenantId: String
    }
}

extension Cloudflare.Path.Tenant {
    public var accounts: Cloudflare.Path.Tenant.Accounts { .init(contract: contract, tenantId: tenantId) }
}

extension Cloudflare.Path.Tenant.Accounts {
    public func list(
        accountPubname: String? = nil,
        accountPubnameStartsWith: String? = nil,
        accountPubnameEndsWith: String? = nil,
        accountPubnameContains: String? = nil,
        name: String? = nil,
        nameStartsWith: String? = nil,
        nameEndsWith: String? = nil,
        nameContains: String? = nil,
        status: CloudflareContracts43.Tenants.Accounts.Request.ListQuery.Status? = nil,
        orderBy: String? = nil,
        direction: CloudflareContracts43.Tenants.Accounts.Request.ListQuery.Direction? = nil,
        includeTotal: Bool? = nil,
        pageToken: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Tenants.Accounts.Reply.List {
        try await self.contract.tenants.accounts.list(
            tenantId: self.tenantId,
            CloudflareContracts43.Tenants.Accounts.Request.ListQuery(
                accountPubname: accountPubname,
                accountPubnameStartsWith: accountPubnameStartsWith,
                accountPubnameEndsWith: accountPubnameEndsWith,
                accountPubnameContains: accountPubnameContains,
                name: name,
                nameStartsWith: nameStartsWith,
                nameEndsWith: nameEndsWith,
                nameContains: nameContains,
                status: status,
                orderBy: orderBy,
                direction: direction,
                includeTotal: includeTotal,
                pageToken: pageToken,
                pageSize: pageSize
            )
        )
    }
}

extension Cloudflare.Path.Tenant {
    public struct CustomNs: Sendable {
        package let contract: CloudflareContracts.API
        package let tenantId: String
    }
}

extension Cloudflare.Path.Tenant {
    public var customNs: Cloudflare.Path.Tenant.CustomNs { .init(contract: contract, tenantId: tenantId) }
}

extension Cloudflare.Path.Tenant.CustomNs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversTcnsResponseCollection { try await self.contract.tenants.customNs.list(tenantId: self.tenantId) }

    public func create(nsName: Coder::Coder.Text<Domain::Domain>, nsSet: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversTcnsResponseSingle {
        try await self.contract.tenants.customNs.create(tenantId: self.tenantId, CloudflareContracts43.Tenants.CustomNs.Request.Create(nsName: nsName, nsSet: nsSet))
    }
}

extension Cloudflare.Path.Tenant {
    public struct CustomNsStep: Sendable {
        package let contract: CloudflareContracts.API
        package let tenantId: String
        package let customNsId: Coder::Coder.Text<Domain::Domain>
    }
}

extension Cloudflare.Path.Tenant {
    public func customNs(_ customNsId: Coder::Coder.Text<Domain::Domain>) -> Cloudflare.Path.Tenant.CustomNsStep { .init(contract: contract, tenantId: tenantId, customNsId: customNsId) }
}

extension Cloudflare.Path.Tenant.CustomNsStep {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversEmptyResponse3 {
        try await self.contract.tenants.customNs.delete(tenantId: self.tenantId, customNsId: self.customNsId)
    }
}

extension Cloudflare.Path {
    public struct Zone: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path {
    public func zone(_ zoneId: String) -> Cloudflare.Path.Zone { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts47.Zones.Reply.Get { try await self.contract.zones.get(zoneId: self.zoneId) }

    public func update(
        paused: Bool? = nil,
        plan: Cloudflare.TenantUnit? = nil,
        type: CloudflareContracts47.Zones.Request.Update.TypeValue? = nil,
        vanityNameServers: [Coder::Coder.Text<Domain::Domain>]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Zones.Reply.Update {
        try await self.contract.zones.update(zoneId: self.zoneId, CloudflareContracts47.Zones.Request.Update(paused: paused, plan: plan, type: type, vanityNameServers: vanityNameServers))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ZonesApiResponseSingleId { try await self.contract.zones.delete(zoneId: self.zoneId) }

    public func invalidateCache(_ request: CloudflareContracts47.Zones.Request.InvalidateCacheBody) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId {
        try await self.contract.zones.invalidateCache(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone {
    public struct Access: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var access: Cloudflare.Path.Zone.Access { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public var apps: Cloudflare.Path.Zone.Access.Apps { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.Apps {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection22 { try await self.contract.zones.access.apps.list(zoneId: self.zoneId) }

    public func create(_ request: Cloudflare.AccessApps) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Access.Apps.Reply.Create {
        try await self.contract.zones.access.apps.create(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Access.Apps {
    public struct Ca: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access.Apps {
    public var ca: Cloudflare.Path.Zone.Access.Apps.Ca { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.Apps.Ca {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection20 { try await self.contract.zones.access.apps.ca.list(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Access {
    public struct Certificates: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public var certificates: Cloudflare.Path.Zone.Access.Certificates { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.Certificates {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection21 { try await self.contract.zones.access.certificates.list(zoneId: self.zoneId) }

    public func create(certificate: String, name: String, associatedHostnames: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse21 {
        try await self.contract.zones.access.certificates.create(
            zoneId: self.zoneId,
            CloudflareContracts35.Zones.Access.Certificates.Request.Create(certificate: certificate, name: name, associatedHostnames: associatedHostnames)
        )
    }
}

extension Cloudflare.Path.Zone.Access.Certificates {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access.Certificates {
    public var settings: Cloudflare.Path.Zone.Access.Certificates.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.Certificates.Settings {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames2 { try await self.contract.zones.access.certificates.settings.list(zoneId: self.zoneId) }

    public func replace(settings: [Cloudflare.AccessSettings2]) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames2 {
        try await self.contract.zones.access.certificates.settings.replace(zoneId: self.zoneId, CloudflareContracts35.Zones.Access.Certificates.Settings.Request.Replace(settings: settings))
    }
}

extension Cloudflare.Path.Zone.Access {
    public struct Groups: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public var groups: Cloudflare.Path.Zone.Access.Groups { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.Groups {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection18 { try await self.contract.zones.access.groups.list(zoneId: self.zoneId) }

    public func create(
        include: [Cloudflare.AccessRule],
        name: String,
        exclude: [Cloudflare.AccessRule]? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse18 {
        try await self.contract.zones.access.groups.create(
            zoneId: self.zoneId,
            CloudflareContracts35.Zones.Access.Groups.Request.Create(include: include, name: name, exclude: exclude, require: require)
        )
    }
}

extension Cloudflare.Path.Zone.Access {
    public struct IdentityProviders: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public var identityProviders: Cloudflare.Path.Zone.Access.IdentityProviders { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.IdentityProviders {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection17 { try await self.contract.zones.access.identityProviders.list(zoneId: self.zoneId) }

    public func create(_ request: Cloudflare.AccessIdentityProviders2) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse17 {
        try await self.contract.zones.access.identityProviders.create(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Access {
    public struct Organizations: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public var organizations: Cloudflare.Path.Zone.Access.Organizations { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.Organizations {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessGetResponse2 { try await self.contract.zones.access.organizations.get(zoneId: self.zoneId) }

    public func create(
        authDomain: String? = nil,
        isUiReadOnly: Bool? = nil,
        loginDesign: Cloudflare.AccessLoginDesign? = nil,
        name: String? = nil,
        strictServiceTokenAuth: Bool? = nil,
        uiReadOnlyToggleReason: String? = nil,
        userSeatExpirationInactiveTime: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse16 {
        try await self.contract.zones.access.organizations.create(
            zoneId: self.zoneId,
            CloudflareContracts35.Zones.Access.Organizations.Request.Create(
                authDomain: authDomain,
                isUiReadOnly: isUiReadOnly,
                loginDesign: loginDesign,
                name: name,
                strictServiceTokenAuth: strictServiceTokenAuth,
                uiReadOnlyToggleReason: uiReadOnlyToggleReason,
                userSeatExpirationInactiveTime: userSeatExpirationInactiveTime
            )
        )
    }

    public func replace(
        authDomain: String? = nil,
        isUiReadOnly: Bool? = nil,
        loginDesign: Cloudflare.AccessLoginDesign? = nil,
        name: String? = nil,
        strictServiceTokenAuth: Bool? = nil,
        uiReadOnlyToggleReason: String? = nil,
        userSeatExpirationInactiveTime: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse16 {
        try await self.contract.zones.access.organizations.replace(
            zoneId: self.zoneId,
            CloudflareContracts35.Zones.Access.Organizations.Request.Replace(
                authDomain: authDomain,
                isUiReadOnly: isUiReadOnly,
                loginDesign: loginDesign,
                name: name,
                strictServiceTokenAuth: strictServiceTokenAuth,
                uiReadOnlyToggleReason: uiReadOnlyToggleReason,
                userSeatExpirationInactiveTime: userSeatExpirationInactiveTime
            )
        )
    }
}

extension Cloudflare.Path.Zone.Access.Organizations {
    public struct RevokeUser: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access.Organizations {
    public var revokeUser: Cloudflare.Path.Zone.Access.Organizations.RevokeUser { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.Organizations.RevokeUser {
    public func create(email: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse {
        try await self.contract.zones.access.organizations.revokeUser.create(zoneId: self.zoneId, CloudflareContracts35.Zones.Access.Organizations.RevokeUser.Request.Create(email: email))
    }
}

extension Cloudflare.Path.Zone.Access {
    public struct ServiceTokens: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public var serviceTokens: Cloudflare.Path.Zone.Access.ServiceTokens { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Access.ServiceTokens {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection19 { try await self.contract.zones.access.serviceTokens.list(zoneId: self.zoneId) }

    public func create(
        name: String,
        clientSecretVersion: Int64? = nil,
        duration: String? = nil,
        enabled: Bool? = nil,
        previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessCreateResponse2 {
        try await self.contract.zones.access.serviceTokens.create(
            zoneId: self.zoneId,
            CloudflareContracts35.Zones.Access.ServiceTokens.Request.Create(
                name: name,
                clientSecretVersion: clientSecretVersion,
                duration: duration,
                enabled: enabled,
                previousClientSecretExpiresAt: previousClientSecretExpiresAt,
                tags: tags
            )
        )
    }
}

extension Cloudflare.Path.Zone.Access {
    public struct App: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Zone.Access {
    public func app(_ appId: String) -> Cloudflare.Path.Zone.Access.App { .init(contract: contract, zoneId: zoneId, appId: appId) }
}

extension Cloudflare.Path.Zone.Access.App {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse22 { try await self.contract.zones.access.apps.get(zoneId: self.zoneId, appId: self.appId) }

    public func replace(_ request: Cloudflare.AccessApps) async throws(Cloudflare.Failure) -> CloudflareContracts35.Zones.Access.Apps.Reply.Replace {
        try await self.contract.zones.access.apps.replace(zoneId: self.zoneId, appId: self.appId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse { try await self.contract.zones.access.apps.delete(zoneId: self.zoneId, appId: self.appId) }

    public func revokeTokens() async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse2 { try await self.contract.zones.access.apps.revokeTokens(zoneId: self.zoneId, appId: self.appId) }
}

extension Cloudflare.Path.Zone.Access.App {
    public struct Ca: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Zone.Access.App {
    public var ca: Cloudflare.Path.Zone.Access.App.Ca { .init(contract: contract, zoneId: zoneId, appId: appId) }
}

extension Cloudflare.Path.Zone.Access.App.Ca {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse20 { try await self.contract.zones.access.apps.ca.get(zoneId: self.zoneId, appId: self.appId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse20 { try await self.contract.zones.access.apps.ca.create(zoneId: self.zoneId, appId: self.appId) }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse2 { try await self.contract.zones.access.apps.ca.delete(zoneId: self.zoneId, appId: self.appId) }
}

extension Cloudflare.Path.Zone.Access.App {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Zone.Access.App {
    public var policies: Cloudflare.Path.Zone.Access.App.Policies { .init(contract: contract, zoneId: zoneId, appId: appId) }
}

extension Cloudflare.Path.Zone.Access.App.Policies {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection23 { try await self.contract.zones.access.apps.policies.list(zoneId: self.zoneId, appId: self.appId) }

    public func create(
        decision: CloudflareContracts35.Zones.Access.Apps.Policies.Request.Create.Decision,
        include: [Cloudflare.AccessRule],
        name: String,
        approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
        approvalRequired: Bool? = nil,
        exclude: [Cloudflare.AccessRule]? = nil,
        isolationRequired: Bool? = nil,
        precedence: Int64? = nil,
        purposeJustificationPrompt: String? = nil,
        purposeJustificationRequired: Bool? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse23 {
        try await self.contract.zones.access.apps.policies.create(
            zoneId: self.zoneId,
            appId: self.appId,
            CloudflareContracts35.Zones.Access.Apps.Policies.Request.Create(
                decision: decision,
                include: include,
                name: name,
                approvalGroups: approvalGroups,
                approvalRequired: approvalRequired,
                exclude: exclude,
                isolationRequired: isolationRequired,
                precedence: precedence,
                purposeJustificationPrompt: purposeJustificationPrompt,
                purposeJustificationRequired: purposeJustificationRequired,
                require: require
            )
        )
    }
}

extension Cloudflare.Path.Zone.Access.App {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Zone.Access.App {
    public var settings: Cloudflare.Path.Zone.Access.App.Settings { .init(contract: contract, zoneId: zoneId, appId: appId) }
}

extension Cloudflare.Path.Zone.Access.App.Settings {
    public func replace(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate {
        try await self.contract.zones.access.apps.settings.replace(
            zoneId: self.zoneId,
            appId: self.appId,
            CloudflareContracts35.Zones.Access.Apps.Settings.Request.Replace(allowIframe: allowIframe, skipInterstitial: skipInterstitial)
        )
    }

    public func update(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate {
        try await self.contract.zones.access.apps.settings.update(
            zoneId: self.zoneId,
            appId: self.appId,
            CloudflareContracts35.Zones.Access.Apps.Settings.Request.Update(allowIframe: allowIframe, skipInterstitial: skipInterstitial)
        )
    }
}

extension Cloudflare.Path.Zone.Access.App {
    public struct UserPolicyChecks: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Zone.Access.App {
    public var userPolicyChecks: Cloudflare.Path.Zone.Access.App.UserPolicyChecks { .init(contract: contract, zoneId: zoneId, appId: appId) }
}

extension Cloudflare.Path.Zone.Access.App.UserPolicyChecks {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyCheckResponse2 {
        try await self.contract.zones.access.apps.userPolicyChecks.get(zoneId: self.zoneId, appId: self.appId)
    }
}

extension Cloudflare.Path.Zone.Access.App {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let appId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Zone.Access.App {
    public func policy(_ policyId: String) -> Cloudflare.Path.Zone.Access.App.Policy { .init(contract: contract, zoneId: zoneId, appId: appId, policyId: policyId) }
}

extension Cloudflare.Path.Zone.Access.App.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse23 {
        try await self.contract.zones.access.apps.policies.get(zoneId: self.zoneId, appId: self.appId, policyId: self.policyId)
    }

    public func replace(
        decision: CloudflareContracts35.Zones.Access.Apps.Policies.Request.Replace.Decision,
        include: [Cloudflare.AccessRule],
        name: String,
        approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
        approvalRequired: Bool? = nil,
        exclude: [Cloudflare.AccessRule]? = nil,
        isolationRequired: Bool? = nil,
        precedence: Int64? = nil,
        purposeJustificationPrompt: String? = nil,
        purposeJustificationRequired: Bool? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse23 {
        try await self.contract.zones.access.apps.policies.replace(
            zoneId: self.zoneId,
            appId: self.appId,
            policyId: self.policyId,
            CloudflareContracts35.Zones.Access.Apps.Policies.Request.Replace(
                decision: decision,
                include: include,
                name: name,
                approvalGroups: approvalGroups,
                approvalRequired: approvalRequired,
                exclude: exclude,
                isolationRequired: isolationRequired,
                precedence: precedence,
                purposeJustificationPrompt: purposeJustificationPrompt,
                purposeJustificationRequired: purposeJustificationRequired,
                require: require
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.zones.access.apps.policies.delete(zoneId: self.zoneId, appId: self.appId, policyId: self.policyId)
    }
}
