public import Cloudflare_Calls_1
public import Cloudflare_Contracts_1
import Cloudflare_Contracts_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import Email
public import IETF_RFC_3339

extension Cloudflare.Path.Account.Access.Organizations {
    public struct Doh: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Organizations {
    public var doh: Cloudflare.Path.Account.Access.Organizations.Doh { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Organizations.Doh {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Get {
        try await self.contract.accounts.access.organizations.doh.get(accountId: self.accountId)
    }

    public func replace(dohJwtDuration: String? = nil, serviceTokenId: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.Organizations.Doh.Reply.Replace {
        try await self.contract.accounts.access.organizations.doh.replace(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Organizations.Doh.Request.Replace(dohJwtDuration: dohJwtDuration, serviceTokenId: serviceTokenId)
        )
    }
}

extension Cloudflare.Path.Account.Access.Organizations {
    public struct RevokeUser: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Organizations {
    public var revokeUser: Cloudflare.Path.Account.Access.Organizations.RevokeUser { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Organizations.RevokeUser {
    public func create(email: String, devices: Bool? = nil, userUid: String? = nil, warpSessionReauth: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse {
        try await self.contract.accounts.access.organizations.revokeUser.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Organizations.RevokeUser.Request.Create(email: email, devices: devices, userUid: userUid, warpSessionReauth: warpSessionReauth)
        )
    }
}

extension Cloudflare.Path.Account.Access.Organizations {
    public struct TrustSettings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Organizations {
    public var trustSettings: Cloudflare.Path.Account.Access.Organizations.TrustSettings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Organizations.TrustSettings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessTrustSettingsResponse { try await self.contract.accounts.access.organizations.trustSettings.get(accountId: self.accountId) }

    public func replace(grantTrustToAllAccountsInOrg: Bool, trustingAccounts: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessTrustSettingsResponse {
        try await self.contract.accounts.access.organizations.trustSettings.replace(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Request.Replace(grantTrustToAllAccountsInOrg: grantTrustToAllAccountsInOrg, trustingAccounts: trustingAccounts)
        )
    }

    public func update(grantTrustToAllAccountsInOrg: Bool? = nil, trustingAccounts: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessTrustSettingsResponse {
        try await self.contract.accounts.access.organizations.trustSettings.update(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Organizations.TrustSettings.Request.Update(grantTrustToAllAccountsInOrg: grantTrustToAllAccountsInOrg, trustingAccounts: trustingAccounts)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessTrustSettingsResponse {
        try await self.contract.accounts.access.organizations.trustSettings.delete(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var policies: Cloudflare.Path.Account.Access.Policies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Policies {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection9 {
        try await self.contract.accounts.access.policies.list(accountId: self.accountId, CloudflareContracts1.Accounts.Access.Policies.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        decision: CloudflareContracts1.Accounts.Access.Policies.Request.Create.Decision,
        include: [Cloudflare.AccessRule],
        name: String,
        approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
        approvalRequired: Bool? = nil,
        connectionRules: Cloudflare.AccessConnectionRules? = nil,
        isolationRequired: Bool? = nil,
        mfaConfig: Cloudflare.AccessMfaConfig? = nil,
        purposeJustificationPrompt: String? = nil,
        purposeJustificationRequired: Bool? = nil,
        sessionDuration: String? = nil,
        exclude: [Cloudflare.AccessRule]? = nil,
        policyResolutionAccountId: String? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse11 {
        try await self.contract.accounts.access.policies.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Policies.Request.Create(
                decision: decision,
                include: include,
                name: name,
                approvalGroups: approvalGroups,
                approvalRequired: approvalRequired,
                connectionRules: connectionRules,
                isolationRequired: isolationRequired,
                mfaConfig: mfaConfig,
                purposeJustificationPrompt: purposeJustificationPrompt,
                purposeJustificationRequired: purposeJustificationRequired,
                sessionDuration: sessionDuration,
                exclude: exclude,
                policyResolutionAccountId: policyResolutionAccountId,
                require: require
            )
        )
    }
}

extension Cloudflare.Path.Account.Access {
    public struct PolicyTests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var policyTests: Cloudflare.Path.Account.Access.PolicyTests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.PolicyTests {
    public func create(policies: [CloudflareContracts1.Accounts.Access.PolicyTests.Request.Create.Policies]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyInitResp {
        try await self.contract.accounts.access.policyTests.create(accountId: self.accountId, CloudflareContracts1.Accounts.Access.PolicyTests.Request.Create(policies: policies))
    }
}

extension Cloudflare.Path.Account.Access {
    public struct SamlCertificates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var samlCertificates: Cloudflare.Path.Account.Access.SamlCertificates { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.SamlCertificates {
    public func list(page: Int64? = nil, perPage: Int64? = nil, id: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessCertificateSetListResponse {
        try await self.contract.accounts.access.samlCertificates.list(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.Access.SamlCertificates.Request.ListQuery(page: page, perPage: perPage, id: id)
        )
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Seats: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var seats: Cloudflare.Path.Account.Access.Seats { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Seats {
    public func update(_ request: [Cloudflare.AccessSeat]) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection13 {
        try await self.contract.accounts.access.seats.update(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct ServiceTokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var serviceTokens: Cloudflare.Path.Account.Access.ServiceTokens { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.ServiceTokens {
    public func list(name: String? = nil, search: String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection4 {
        try await self.contract.accounts.access.serviceTokens.list(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.Access.ServiceTokens.Request.ListQuery(name: name, search: search, page: page, perPage: perPage)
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
        try await self.contract.accounts.access.serviceTokens.create(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Create(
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

extension Cloudflare.Path.Account.Access {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var tags: Cloudflare.Path.Account.Access.Tags { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Tags {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection15 {
        try await self.contract.accounts.access.tags.list(accountId: self.accountId, CloudflareContracts2.Accounts.Access.Tags.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse15 {
        try await self.contract.accounts.access.tags.create(accountId: self.accountId, CloudflareContracts2.Accounts.Access.Tags.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Access {
    public struct UserPopulations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var userPopulations: Cloudflare.Path.Account.Access.UserPopulations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.UserPopulations {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection3 {
        try await self.contract.accounts.access.userPopulations.list(accountId: self.accountId, CloudflareContracts2.Accounts.Access.UserPopulations.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(name: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse5 {
        try await self.contract.accounts.access.userPopulations.create(accountId: self.accountId, CloudflareContracts2.Accounts.Access.UserPopulations.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Users: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var users: Cloudflare.Path.Account.Access.Users { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Users {
    public func list(
        name: String? = nil,
        email: String? = nil,
        search: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection24 {
        try await self.contract.accounts.access.users.list(
            accountId: self.accountId,
            CloudflareContracts2.Accounts.Access.Users.Request.ListQuery(name: name, email: email, search: search, page: page, perPage: perPage)
        )
    }

    public func create(email: Coder::Coder.Text<Email::Email.Address>, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleUserResponse {
        try await self.contract.accounts.access.users.create(accountId: self.accountId, CloudflareContracts2.Accounts.Access.Users.Request.Create(email: email, name: name))
    }
}

extension Cloudflare.Path.Account.Access {
    public struct App: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func app(_ appId: String) -> Cloudflare.Path.Account.Access.App { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Access.App {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse9 { try await self.contract.accounts.access.apps.get(accountId: self.accountId, appId: self.appId) }

    public func replace(_ request: Cloudflare.AccessAppRequest) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.Apps.Reply.Replace {
        try await self.contract.accounts.access.apps.replace(accountId: self.accountId, appId: self.appId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse { try await self.contract.accounts.access.apps.delete(accountId: self.accountId, appId: self.appId) }

    public func revokeTokens() async throws(Cloudflare.Failure) -> Cloudflare.AccessEmptyResponse2 {
        try await self.contract.accounts.access.apps.revokeTokens(accountId: self.accountId, appId: self.appId)
    }
}

extension Cloudflare.Path.Account.Access.App {
    public struct Ca: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Access.App {
    public var ca: Cloudflare.Path.Account.Access.App.Ca { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Access.App.Ca {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse6 { try await self.contract.accounts.access.apps.ca.get(accountId: self.accountId, appId: self.appId) }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse6 { try await self.contract.accounts.access.apps.ca.create(accountId: self.accountId, appId: self.appId) }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse2 { try await self.contract.accounts.access.apps.ca.delete(accountId: self.accountId, appId: self.appId) }
}

extension Cloudflare.Path.Account.Access.App {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Access.App {
    public var policies: Cloudflare.Path.Account.Access.App.Policies { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Access.App.Policies {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection8 {
        try await self.contract.accounts.access.apps.policies.list(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts1.Accounts.Access.Apps.Policies.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(_ request: Cloudflare.AccessAppPolicyWriteRequest) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10 {
        try await self.contract.accounts.access.apps.policies.create(accountId: self.accountId, appId: self.appId, request)
    }
}

extension Cloudflare.Path.Account.Access.App {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Access.App {
    public var settings: Cloudflare.Path.Account.Access.App.Settings { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Access.App.Settings {
    public func replace(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate {
        try await self.contract.accounts.access.apps.settings.replace(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts1.Accounts.Access.Apps.Settings.Request.Replace(allowIframe: allowIframe, skipInterstitial: skipInterstitial)
        )
    }

    public func update(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate {
        try await self.contract.accounts.access.apps.settings.update(
            accountId: self.accountId,
            appId: self.appId,
            CloudflareContracts1.Accounts.Access.Apps.Settings.Request.Update(allowIframe: allowIframe, skipInterstitial: skipInterstitial)
        )
    }
}

extension Cloudflare.Path.Account.Access.App {
    public struct UserPolicyChecks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Access.App {
    public var userPolicyChecks: Cloudflare.Path.Account.Access.App.UserPolicyChecks { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Access.App.UserPolicyChecks {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyCheckResponse {
        try await self.contract.accounts.access.apps.userPolicyChecks.get(accountId: self.accountId, appId: self.appId)
    }
}

extension Cloudflare.Path.Account.Access.App {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Access.App {
    public func policy(_ policyId: String) -> Cloudflare.Path.Account.Access.App.Policy { .init(contract: contract, accountId: accountId, appId: appId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Access.App.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10 {
        try await self.contract.accounts.access.apps.policies.get(accountId: self.accountId, appId: self.appId, policyId: self.policyId)
    }

    public func replace(_ request: Cloudflare.AccessAppPolicyWriteRequest) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse10 {
        try await self.contract.accounts.access.apps.policies.replace(accountId: self.accountId, appId: self.appId, policyId: self.policyId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.accounts.access.apps.policies.delete(accountId: self.accountId, appId: self.appId, policyId: self.policyId)
    }
}

extension Cloudflare.Path.Account.Access.App.Policy {
    public struct MakeReusable: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Access.App.Policy {
    public var makeReusable: Cloudflare.Path.Account.Access.App.Policy.MakeReusable { .init(contract: contract, accountId: accountId, appId: appId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Access.App.Policy.MakeReusable {
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection8 {
        try await self.contract.accounts.access.apps.policies.makeReusable.replace(accountId: self.accountId, appId: self.appId, policyId: self.policyId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Bookmark: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bookmarkId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func bookmark(_ bookmarkId: String) -> Cloudflare.Path.Account.Access.Bookmark { .init(contract: contract, accountId: accountId, bookmarkId: bookmarkId) }
}

extension Cloudflare.Path.Account.Access.Bookmark {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse14 {
        try await self.contract.accounts.access.bookmarks.get(accountId: self.accountId, bookmarkId: self.bookmarkId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse14 {
        try await self.contract.accounts.access.bookmarks.update(accountId: self.accountId, bookmarkId: self.bookmarkId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse14 {
        try await self.contract.accounts.access.bookmarks.replace(accountId: self.accountId, bookmarkId: self.bookmarkId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.accounts.access.bookmarks.delete(accountId: self.accountId, bookmarkId: self.bookmarkId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Certificate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let certificateId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func certificate(_ certificateId: String) -> Cloudflare.Path.Account.Access.Certificate { .init(contract: contract, accountId: accountId, certificateId: certificateId) }
}

extension Cloudflare.Path.Account.Access.Certificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7 {
        try await self.contract.accounts.access.certificates.get(accountId: self.accountId, certificateId: self.certificateId)
    }

    public func replace(associatedHostnames: [String], name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7 {
        try await self.contract.accounts.access.certificates.replace(
            accountId: self.accountId,
            certificateId: self.certificateId,
            CloudflareContracts1.Accounts.Access.Certificates.Request.Replace(associatedHostnames: associatedHostnames, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse3 {
        try await self.contract.accounts.access.certificates.delete(accountId: self.accountId, certificateId: self.certificateId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct CustomPage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let customPageId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func customPage(_ customPageId: String) -> Cloudflare.Path.Account.Access.CustomPage { .init(contract: contract, accountId: accountId, customPageId: customPageId) }
}

extension Cloudflare.Path.Account.Access.CustomPage {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse12 {
        try await self.contract.accounts.access.customPages.get(accountId: self.accountId, customPageId: self.customPageId)
    }

    public func replace(
        customHtml: String,
        name: String,
        type: CloudflareContracts1.Accounts.Access.CustomPages.Request.Replace.TypeValue,
        appCount: Int64? = nil,
        contractVersion: Int64? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        uid: String? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseWithoutHtml {
        try await self.contract.accounts.access.customPages.replace(
            accountId: self.accountId,
            customPageId: self.customPageId,
            CloudflareContracts1.Accounts.Access.CustomPages.Request.Replace(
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

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse3 {
        try await self.contract.accounts.access.customPages.delete(accountId: self.accountId, customPageId: self.customPageId)
    }
}
