public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
import Cloudflare_Contracts_42
public import Cloudflare_Contracts_43
public import Cloudflare_Contracts_44
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Zone.WaitingRoom {
    public struct Rule: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let waitingRoomId: String
        package let ruleId: String
    }
}

extension Cloudflare.Path.Zone.WaitingRoom {
    public func rule(_ ruleId: String) -> Cloudflare.Path.Zone.WaitingRoom.Rule { .init(contract: contract, zoneId: zoneId, waitingRoomId: waitingRoomId, ruleId: ruleId) }
}

extension Cloudflare.Path.Zone.WaitingRoom.Rule {
    public func update(
        expression: String,
        description: String? = nil,
        enabled: Bool? = nil,
        position: Cloudflare.WaitingroomRulePosition? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection {
        try await self.contract.zones.waitingRooms.rules.update(
            zoneId: self.zoneId,
            waitingRoomId: self.waitingRoomId,
            ruleId: self.ruleId,
            CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Update(expression: expression, description: description, enabled: enabled, position: position)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection {
        try await self.contract.zones.waitingRooms.rules.delete(zoneId: self.zoneId, waitingRoomId: self.waitingRoomId, ruleId: self.ruleId)
    }
}

extension Cloudflare.Path {
    public struct Scope: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path {
    public func scope(_ accountOrZone: String, _ accountOrZoneId: String) -> Cloudflare.Path.Scope { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope {
    public struct Subscriptions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var subscriptions: Cloudflare.Path.Scope.Subscriptions { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Subscriptions {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseCollection {
        try await self.contract.subscriptions.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts43.Subscriptions.Request.ListAccountOrZoneQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        app: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.App? = nil,
        componentValues: [Cloudflare.BillSubsComponentValue]? = nil,
        currency: String? = nil,
        currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        currentPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        frequency: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.Frequency? = nil,
        id: String? = nil,
        price: Double? = nil,
        ratePlan: Cloudflare.BillSubsRatePlan? = nil,
        state: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.State? = nil,
        zone: CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone.Zone? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAccountSubscriptionResponseSingle {
        try await self.contract.subscriptions.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts43.Subscriptions.Request.CreateAccountOrZone(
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

extension Cloudflare.Path.Scope {
    public struct Access: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var access: Cloudflare.Path.Scope.Access { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public var apps: Cloudflare.Path.Scope.Access.Apps { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.Apps {
    public func list(
        name: String? = nil,
        domain: String? = nil,
        aud: String? = nil,
        targetAttributes: String? = nil,
        exact: Bool? = nil,
        search: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection7 {
        try await self.contract.access.apps.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Apps.Request.ListQuery(name: name, domain: domain, aud: aud, targetAttributes: targetAttributes, exact: exact, search: search, page: page, perPage: perPage)
        )
    }

    public func create(_ request: Cloudflare.AccessAppRequest) async throws(Cloudflare.Failure) -> CloudflareContracts44.Access.Apps.Reply.Create {
        try await self.contract.access.apps.create(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, request)
    }
}

extension Cloudflare.Path.Scope.Access.Apps {
    public struct Ca: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access.Apps {
    public var ca: Cloudflare.Path.Scope.Access.Apps.Ca { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.Apps.Ca {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection5 {
        try await self.contract.access.apps.ca.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Apps.Ca.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct Certificates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public var certificates: Cloudflare.Path.Scope.Access.Certificates { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.Certificates {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection6 {
        try await self.contract.access.certificates.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Certificates.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(certificate: String, name: String, associatedHostnames: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7 {
        try await self.contract.access.certificates.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Certificates.Request.Create(certificate: certificate, name: name, associatedHostnames: associatedHostnames)
        )
    }
}

extension Cloudflare.Path.Scope.Access.Certificates {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access.Certificates {
    public var settings: Cloudflare.Path.Scope.Access.Certificates.Settings { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.Certificates.Settings {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames {
        try await self.contract.access.certificates.settings.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }

    public func replace(settings: [Cloudflare.AccessSettings]) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames {
        try await self.contract.access.certificates.settings.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Certificates.Settings.Request.Replace(settings: settings)
        )
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct Groups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public var groups: Cloudflare.Path.Scope.Access.Groups { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.Groups {
    public func list(name: String? = nil, search: String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection2 {
        try await self.contract.access.groups.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Groups.Request.ListQuery(name: name, search: search, page: page, perPage: perPage)
        )
    }

    public func create(
        include: [Cloudflare.AccessRule],
        name: String,
        exclude: [Cloudflare.AccessRule]? = nil,
        isDefault: Bool? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4 {
        try await self.contract.access.groups.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Groups.Request.Create(include: include, name: name, exclude: exclude, isDefault: isDefault, require: require)
        )
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct IdentityProviders: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public var identityProviders: Cloudflare.Path.Scope.Access.IdentityProviders { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.IdentityProviders {
    public func list(scimEnabled: String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection {
        try await self.contract.access.identityProviders.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.IdentityProviders.Request.ListQuery(scimEnabled: scimEnabled, page: page, perPage: perPage)
        )
    }

    public func create(_ request: Cloudflare.AccessIdentityProviders) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3 {
        try await self.contract.access.identityProviders.create(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, request)
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct Organizations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public var organizations: Cloudflare.Path.Scope.Access.Organizations { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.Organizations {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessGetResponse {
        try await self.contract.access.organizations.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }

    public func create(
        allowAuthenticateViaWarp: Bool? = nil,
        authDomain: String? = nil,
        autoRedirectToIdentity: Bool? = nil,
        denyUnmatchedRequests: Bool? = nil,
        denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
        disableEndUserAppCreation: Bool? = nil,
        isUiReadOnly: Bool? = nil,
        loginDesign: Cloudflare.AccessLoginDesign? = nil,
        mfaConfig: Cloudflare.AccessOrgMfaConfig? = nil,
        mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements? = nil,
        mfaRequiredForAllApps: Bool? = nil,
        name: String? = nil,
        serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity? = nil,
        sessionDuration: String? = nil,
        strictServiceTokenAuth: Bool? = nil,
        uiReadOnlyToggleReason: String? = nil,
        userSeatExpirationInactiveTime: String? = nil,
        warpAuthNonBrowser401: Bool? = nil,
        warpAuthSessionDuration: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse {
        try await self.contract.access.organizations.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Organizations.Request.Create(
                allowAuthenticateViaWarp: allowAuthenticateViaWarp,
                authDomain: authDomain,
                autoRedirectToIdentity: autoRedirectToIdentity,
                denyUnmatchedRequests: denyUnmatchedRequests,
                denyUnmatchedRequestsExemptedZoneNames: denyUnmatchedRequestsExemptedZoneNames,
                disableEndUserAppCreation: disableEndUserAppCreation,
                isUiReadOnly: isUiReadOnly,
                loginDesign: loginDesign,
                mfaConfig: mfaConfig,
                mfaPivKeyRequirements: mfaPivKeyRequirements,
                mfaRequiredForAllApps: mfaRequiredForAllApps,
                name: name,
                serviceTokenInactivity: serviceTokenInactivity,
                sessionDuration: sessionDuration,
                strictServiceTokenAuth: strictServiceTokenAuth,
                uiReadOnlyToggleReason: uiReadOnlyToggleReason,
                userSeatExpirationInactiveTime: userSeatExpirationInactiveTime,
                warpAuthNonBrowser401: warpAuthNonBrowser401,
                warpAuthSessionDuration: warpAuthSessionDuration
            )
        )
    }

    public func replace(
        allowAuthenticateViaWarp: Bool? = nil,
        authDomain: String? = nil,
        autoRedirectToIdentity: Bool? = nil,
        customPages: Cloudflare.AccessCustomPages? = nil,
        denyUnmatchedRequests: Bool? = nil,
        denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
        disableEndUserAppCreation: Bool? = nil,
        isUiReadOnly: Bool? = nil,
        loginDesign: Cloudflare.AccessLoginDesign? = nil,
        mfaConfig: Cloudflare.AccessOrgMfaConfig? = nil,
        mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements? = nil,
        mfaRequiredForAllApps: Bool? = nil,
        name: String? = nil,
        serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity? = nil,
        sessionDuration: String? = nil,
        strictServiceTokenAuth: Bool? = nil,
        uiReadOnlyToggleReason: String? = nil,
        userSeatExpirationInactiveTime: String? = nil,
        warpAuthNonBrowser401: Bool? = nil,
        warpAuthSessionDuration: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse {
        try await self.contract.access.organizations.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Organizations.Request.Replace(
                allowAuthenticateViaWarp: allowAuthenticateViaWarp,
                authDomain: authDomain,
                autoRedirectToIdentity: autoRedirectToIdentity,
                customPages: customPages,
                denyUnmatchedRequests: denyUnmatchedRequests,
                denyUnmatchedRequestsExemptedZoneNames: denyUnmatchedRequestsExemptedZoneNames,
                disableEndUserAppCreation: disableEndUserAppCreation,
                isUiReadOnly: isUiReadOnly,
                loginDesign: loginDesign,
                mfaConfig: mfaConfig,
                mfaPivKeyRequirements: mfaPivKeyRequirements,
                mfaRequiredForAllApps: mfaRequiredForAllApps,
                name: name,
                serviceTokenInactivity: serviceTokenInactivity,
                sessionDuration: sessionDuration,
                strictServiceTokenAuth: strictServiceTokenAuth,
                uiReadOnlyToggleReason: uiReadOnlyToggleReason,
                userSeatExpirationInactiveTime: userSeatExpirationInactiveTime,
                warpAuthNonBrowser401: warpAuthNonBrowser401,
                warpAuthSessionDuration: warpAuthSessionDuration
            )
        )
    }

    public func update(
        allowAuthenticateViaWarp: Bool? = nil,
        authDomain: String? = nil,
        autoRedirectToIdentity: Bool? = nil,
        customPages: Cloudflare.AccessCustomPages? = nil,
        denyUnmatchedRequests: Bool? = nil,
        denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
        disableEndUserAppCreation: Bool? = nil,
        isUiReadOnly: Bool? = nil,
        loginDesign: Cloudflare.AccessLoginDesign? = nil,
        mfaConfig: Cloudflare.AccessOrgMfaConfig? = nil,
        mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements? = nil,
        mfaRequiredForAllApps: Bool? = nil,
        name: String? = nil,
        serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity? = nil,
        sessionDuration: String? = nil,
        strictServiceTokenAuth: Bool? = nil,
        uiReadOnlyToggleReason: String? = nil,
        userSeatExpirationInactiveTime: String? = nil,
        warpAuthNonBrowser401: Bool? = nil,
        warpAuthSessionDuration: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse {
        try await self.contract.access.organizations.update(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Organizations.Request.Update(
                allowAuthenticateViaWarp: allowAuthenticateViaWarp,
                authDomain: authDomain,
                autoRedirectToIdentity: autoRedirectToIdentity,
                customPages: customPages,
                denyUnmatchedRequests: denyUnmatchedRequests,
                denyUnmatchedRequestsExemptedZoneNames: denyUnmatchedRequestsExemptedZoneNames,
                disableEndUserAppCreation: disableEndUserAppCreation,
                isUiReadOnly: isUiReadOnly,
                loginDesign: loginDesign,
                mfaConfig: mfaConfig,
                mfaPivKeyRequirements: mfaPivKeyRequirements,
                mfaRequiredForAllApps: mfaRequiredForAllApps,
                name: name,
                serviceTokenInactivity: serviceTokenInactivity,
                sessionDuration: sessionDuration,
                strictServiceTokenAuth: strictServiceTokenAuth,
                uiReadOnlyToggleReason: uiReadOnlyToggleReason,
                userSeatExpirationInactiveTime: userSeatExpirationInactiveTime,
                warpAuthNonBrowser401: warpAuthNonBrowser401,
                warpAuthSessionDuration: warpAuthSessionDuration
            )
        )
    }
}

extension Cloudflare.Path.Scope.Access.Organizations {
    public struct RevokeUser: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access.Organizations {
    public var revokeUser: Cloudflare.Path.Scope.Access.Organizations.RevokeUser { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.Organizations.RevokeUser {
    public func create(email: String, devices: Bool? = nil, userUid: String? = nil, warpSessionReauth: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse {
        try await self.contract.access.organizations.revokeUser.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.Organizations.RevokeUser.Request.Create(email: email, devices: devices, userUid: userUid, warpSessionReauth: warpSessionReauth)
        )
    }
}

extension Cloudflare.Path.Scope.Access {
    public struct ServiceTokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public var serviceTokens: Cloudflare.Path.Scope.Access.ServiceTokens { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Access.ServiceTokens {
    public func list(name: String? = nil, search: String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection4 {
        try await self.contract.access.serviceTokens.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.ServiceTokens.Request.ListQuery(name: name, search: search, page: page, perPage: perPage)
        )
    }

    public func create(
        name: String,
        clientSecretVersion: Int64? = nil,
        duration: String? = nil,
        enabled: Bool? = nil,
        previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessCreateResponse {
        try await self.contract.access.serviceTokens.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts44.Access.ServiceTokens.Request.Create(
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

extension Cloudflare.Path.Scope.Access {
    public struct App: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Scope.Access {
    public func app(_ appId: String) -> Cloudflare.Path.Scope.Access.App { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, appId: appId) }
}

extension Cloudflare.Path.Scope.Access.App {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse9 {
        try await self.contract.access.apps.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId)
    }

    public func replace(_ request: Cloudflare.AccessAppRequest) async throws(Cloudflare.Failure) -> CloudflareContracts44.Access.Apps.Reply.Replace {
        try await self.contract.access.apps.replace(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.access.apps.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId)
    }

    public func revokeTokens() async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse2 {
        try await self.contract.access.apps.revokeTokens(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId)
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public struct Ca: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public var ca: Cloudflare.Path.Scope.Access.App.Ca { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, appId: appId) }
}

extension Cloudflare.Path.Scope.Access.App.Ca {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse6 {
        try await self.contract.access.apps.ca.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId)
    }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse6 {
        try await self.contract.access.apps.ca.create(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse2 {
        try await self.contract.access.apps.ca.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId)
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Scope.Access.App {
    public var policies: Cloudflare.Path.Scope.Access.App.Policies { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, appId: appId) }
}

extension Cloudflare.Path.Scope.Access.App.Policies {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection8 {
        try await self.contract.access.apps.policies.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            appId: self.appId,
            CloudflareContracts44.Access.Apps.Policies.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(_ request: Cloudflare.AccessAppPolicyWriteRequest) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10 {
        try await self.contract.access.apps.policies.create(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, appId: self.appId, request)
    }
}
