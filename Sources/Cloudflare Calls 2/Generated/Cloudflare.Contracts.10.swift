public import Cloudflare_Calls_1
public import Cloudflare_Contracts_1
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_9
public import Coder
public import Email
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Access {
    public struct Bookmarks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var bookmarks: Cloudflare.Path.Account.Access.Bookmarks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Bookmarks {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection14 { try await self.contract.accounts.access.bookmarks.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Access {
    public struct Certificates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var certificates: Cloudflare.Path.Account.Access.Certificates { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Certificates {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection6 {
        try await self.contract.accounts.access.certificates.list(accountId: self.accountId, CloudflareContracts1.Accounts.Access.Certificates.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(certificate: String, name: String, associatedHostnames: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7 {
        try await self.contract.accounts.access.certificates.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Certificates.Request.Create(certificate: certificate, name: name, associatedHostnames: associatedHostnames)
        )
    }
}

extension Cloudflare.Path.Account.Access.Certificates {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Certificates {
    public var settings: Cloudflare.Path.Account.Access.Certificates.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Certificates.Settings {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames {
        try await self.contract.accounts.access.certificates.settings.list(accountId: self.accountId)
    }

    public func replace(settings: [Cloudflare.AccessSettings]) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames {
        try await self.contract.accounts.access.certificates.settings.replace(accountId: self.accountId, CloudflareContracts1.Accounts.Access.Certificates.Settings.Request.Replace(settings: settings))
    }
}

extension Cloudflare.Path.Account.Access {
    public struct CustomPages: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var customPages: Cloudflare.Path.Account.Access.CustomPages { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.CustomPages {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection10 {
        try await self.contract.accounts.access.customPages.list(accountId: self.accountId, CloudflareContracts1.Accounts.Access.CustomPages.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        customHtml: String,
        name: String,
        type: CloudflareContracts1.Accounts.Access.CustomPages.Request.Create.TypeValue,
        appCount: Int64? = nil,
        contractVersion: Int64? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        uid: String? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseWithoutHtml {
        try await self.contract.accounts.access.customPages.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.CustomPages.Request.Create(
                customHtml: customHtml,
                name: name,
                type: type,
                appCount: appCount,
                contractVersion: contractVersion,
                createdAt: createdAt,
                uid: uid,
                updatedAt: updatedAt
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.CustomPages {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.CustomPages {
    public var validate: Cloudflare.Path.Account.Access.CustomPages.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.CustomPages.Validate {
    public func create(
        template: String,
        type: CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request.Create.TypeValue,
        version: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessValidateResponse {
        try await self.contract.accounts.access.customPages.validate.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request.Create(template: template, type: type, version: version)
        )
    }
}

extension Cloudflare.Path.Account.Access {
    public struct GatewayCa: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var gatewayCa: Cloudflare.Path.Account.Access.GatewayCa { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.GatewayCa {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse8 { try await self.contract.accounts.access.gatewayCa.get(accountId: self.accountId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse8 { try await self.contract.accounts.access.gatewayCa.create(accountId: self.accountId) }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse { try await self.contract.accounts.access.gatewayCa.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Access {
    public struct Groups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var groups: Cloudflare.Path.Account.Access.Groups { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Groups {
    public func list(name: String? = nil, search: String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection2 {
        try await self.contract.accounts.access.groups.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Groups.Request.ListQuery(name: name, search: search, page: page, perPage: perPage)
        )
    }

    public func create(
        include: [Cloudflare.AccessRule],
        name: String,
        exclude: [Cloudflare.AccessRule]? = nil,
        isDefault: Bool? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4 {
        try await self.contract.accounts.access.groups.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Groups.Request.Create(include: include, name: name, exclude: exclude, isDefault: isDefault, require: require)
        )
    }
}

extension Cloudflare.Path.Account.Access {
    public struct IdentityProviders: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var identityProviders: Cloudflare.Path.Account.Access.IdentityProviders { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.IdentityProviders {
    public func list(scimEnabled: String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection {
        try await self.contract.accounts.access.identityProviders.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.IdentityProviders.Request.ListQuery(scimEnabled: scimEnabled, page: page, perPage: perPage)
        )
    }

    public func create(_ request: Cloudflare.AccessIdentityProviders) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3 {
        try await self.contract.accounts.access.identityProviders.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct IdpFederationGrants: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var idpFederationGrants: Cloudflare.Path.Account.Access.IdpFederationGrants { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.IdpFederationGrants {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdpFederationGrantListResponse {
        try await self.contract.accounts.access.idpFederationGrants.list(accountId: self.accountId)
    }

    public func create(idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdpFederationGrantResponse {
        try await self.contract.accounts.access.idpFederationGrants.create(accountId: self.accountId, CloudflareContracts1.Accounts.Access.IdpFederationGrants.Request.Create(idpId: idpId))
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Keys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var keys: Cloudflare.Path.Account.Access.Keys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Keys {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse13 { try await self.contract.accounts.access.keys.get(accountId: self.accountId) }

    public func replace(enablePostQuantumKeys: Bool? = nil, keyRotationIntervalDays: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse13 {
        try await self.contract.accounts.access.keys.replace(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Keys.Request.Replace(enablePostQuantumKeys: enablePostQuantumKeys, keyRotationIntervalDays: keyRotationIntervalDays)
        )
    }
}

extension Cloudflare.Path.Account.Access.Keys {
    public struct Rotate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Keys {
    public var rotate: Cloudflare.Path.Account.Access.Keys.Rotate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Keys.Rotate {
    public func create(algorithm: CloudflareContracts1.Accounts.Access.Keys.Rotate.Request.CreateQuery.Algorithm? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse13 {
        try await self.contract.accounts.access.keys.rotate.create(accountId: self.accountId, CloudflareContracts1.Accounts.Access.Keys.Rotate.Request.CreateQuery(algorithm: algorithm))
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var logs: Cloudflare.Path.Account.Access.Logs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Logs {
    public struct AccessRequests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public var accessRequests: Cloudflare.Path.Account.Access.Logs.AccessRequests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Logs.AccessRequests {
    public func list(
        limit: Int64? = nil,
        direction: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        emailExact: Bool? = nil,
        userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        allowedOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AllowedOp? = nil,
        countryCodeOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.CountryCodeOp? = nil,
        appTypeOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AppTypeOp? = nil,
        appUidOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.AppUidOp? = nil,
        rayIdOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.RayIdOp? = nil,
        emailOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.EmailOp? = nil,
        idpOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.IdpOp? = nil,
        nonIdentityOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.NonIdentityOp? = nil,
        userIdOp: CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery.UserIdOp? = nil,
        fields: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection11 {
        try await self.contract.accounts.access.logs.accessRequests.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Logs.AccessRequests.Request.ListQuery(
                limit: limit,
                direction: direction,
                since: since,
                until: until,
                page: page,
                perPage: perPage,
                email: email,
                emailExact: emailExact,
                userId: userId,
                allowedOp: allowedOp,
                countryCodeOp: countryCodeOp,
                appTypeOp: appTypeOp,
                appUidOp: appUidOp,
                rayIdOp: rayIdOp,
                emailOp: emailOp,
                idpOp: idpOp,
                nonIdentityOp: nonIdentityOp,
                userIdOp: userIdOp,
                fields: fields
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public struct IdpDiagnostics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public var idpDiagnostics: Cloudflare.Path.Account.Access.Logs.IdpDiagnostics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Logs.IdpDiagnostics {
    public func list(
        idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        rayId: String? = nil,
        userEmail: String? = nil,
        env: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Env? = nil,
        outcome: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Outcome? = nil,
        since: CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery.Since? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Reply.List {
        try await self.contract.accounts.access.logs.idpDiagnostics.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Logs.IdpDiagnostics.Request.ListQuery(
                idpId: idpId,
                rayId: rayId,
                userEmail: userEmail,
                env: env,
                outcome: outcome,
                since: since,
                page: page,
                perPage: perPage
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public struct JitRequests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public var jitRequests: Cloudflare.Path.Account.Access.Logs.JitRequests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Logs.JitRequests {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        status: CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request.ListQuery.Status? = nil,
        search: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection12 {
        try await self.contract.accounts.access.logs.jitRequests.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Logs.JitRequests.Request.ListQuery(page: page, perPage: perPage, status: status, search: search, since: since, until: until)
        )
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public struct Scim: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public var scim: Cloudflare.Path.Account.Access.Logs.Scim { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Logs.Scim {
    public struct Updates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Logs.Scim {
    public var updates: Cloudflare.Path.Account.Access.Logs.Scim.Updates { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Logs.Scim.Updates {
    public func list(
        idpId: [String],
        limit: Int64? = nil,
        direction: CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.Status]? = nil,
        resourceType: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.ResourceType]? = nil,
        requestMethod: [CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery.RequestMethod]? = nil,
        resourceUserEmail: [Coder::Coder.Text<Email::Email.Address>]? = nil,
        resourceGroupName: [String]? = nil,
        cfResourceId: [String]? = nil,
        idpResourceId: [String]? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUpdateLogsResponse {
        try await self.contract.accounts.access.logs.scim.updates.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Logs.Scim.Updates.Request.ListQuery(
                idpId: idpId,
                limit: limit,
                direction: direction,
                since: since,
                until: until,
                status: status,
                resourceType: resourceType,
                requestMethod: requestMethod,
                resourceUserEmail: resourceUserEmail,
                resourceGroupName: resourceGroupName,
                cfResourceId: cfResourceId,
                idpResourceId: idpResourceId,
                page: page,
                perPage: perPage
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public struct KnockRequest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let knockRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Access.Logs {
    public func knockRequest(_ knockRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Access.Logs.KnockRequest {
        .init(contract: contract, accountId: accountId, knockRequestId: knockRequestId)
    }
}

extension Cloudflare.Path.Account.Access.Logs.KnockRequest {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseSingle {
        try await self.contract.accounts.access.logs.jitRequests.get(accountId: self.accountId, knockRequestId: self.knockRequestId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Organizations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var organizations: Cloudflare.Path.Account.Access.Organizations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Organizations {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessGetResponse { try await self.contract.accounts.access.organizations.get(accountId: self.accountId) }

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
        try await self.contract.accounts.access.organizations.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Organizations.Request.Create(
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
        try await self.contract.accounts.access.organizations.replace(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Organizations.Request.Replace(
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
        try await self.contract.accounts.access.organizations.update(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Organizations.Request.Update(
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
