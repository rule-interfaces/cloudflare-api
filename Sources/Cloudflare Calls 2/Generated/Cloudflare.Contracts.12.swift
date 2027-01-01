public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Contracts_1
public import Cloudflare_Contracts_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import JSON

extension Cloudflare.Path.Account.Access {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func group(_ groupId: String) -> Cloudflare.Path.Account.Access.Group { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Cloudflare.Path.Account.Access.Group {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4 { try await self.contract.accounts.access.groups.get(accountId: self.accountId, groupId: self.groupId) }

    public func replace(
        include: [Cloudflare.AccessRule],
        name: String,
        exclude: [Cloudflare.AccessRule]? = nil,
        isDefault: Bool? = nil,
        require: [Cloudflare.AccessRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse4 {
        try await self.contract.accounts.access.groups.replace(
            accountId: self.accountId,
            groupId: self.groupId,
            CloudflareContracts1.Accounts.Access.Groups.Request.Replace(include: include, name: name, exclude: exclude, isDefault: isDefault, require: require)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse { try await self.contract.accounts.access.groups.delete(accountId: self.accountId, groupId: self.groupId) }
}

extension Cloudflare.Path.Account.Access {
    public struct IdentityProvider: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identityProviderId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func identityProvider(_ identityProviderId: String) -> Cloudflare.Path.Account.Access.IdentityProvider {
        .init(contract: contract, accountId: accountId, identityProviderId: identityProviderId)
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3 {
        try await self.contract.accounts.access.identityProviders.get(accountId: self.accountId, identityProviderId: self.identityProviderId)
    }

    public func replace(_ request: Cloudflare.AccessIdentityProviders) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse3 {
        try await self.contract.accounts.access.identityProviders.replace(accountId: self.accountId, identityProviderId: self.identityProviderId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.accounts.access.identityProviders.delete(accountId: self.accountId, identityProviderId: self.identityProviderId)
    }

    public func samlCertificate() async throws(Cloudflare.Failure) -> Cloudflare.AccessSamlCertificateSetResponse {
        try await self.contract.accounts.access.identityProviders.samlCertificate(accountId: self.accountId, identityProviderId: self.identityProviderId).body
    }

    public func samlCertificateReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.AccessSamlCertificateSetResponse> {
        try await self.contract.accounts.access.identityProviders.samlCertificate(accountId: self.accountId, identityProviderId: self.identityProviderId)
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider {
    public struct Scim: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identityProviderId: String
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider {
    public var scim: Cloudflare.Path.Account.Access.IdentityProvider.Scim { .init(contract: contract, accountId: accountId, identityProviderId: identityProviderId) }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim {
    public struct Groups: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identityProviderId: String
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim {
    public var groups: Cloudflare.Path.Account.Access.IdentityProvider.Scim.Groups { .init(contract: contract, accountId: accountId, identityProviderId: identityProviderId) }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim.Groups {
    public func list(
        cfResourceId: [String]? = nil,
        idpResourceId: [String]? = nil,
        name: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimGroupsResponse {
        try await self.contract.accounts.access.identityProviders.scim.groups.list(
            accountId: self.accountId,
            identityProviderId: self.identityProviderId,
            CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Groups.Request.ListQuery(cfResourceId: cfResourceId, idpResourceId: idpResourceId, name: name, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim {
    public struct Users: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identityProviderId: String
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim {
    public var users: Cloudflare.Path.Account.Access.IdentityProvider.Scim.Users { .init(contract: contract, accountId: accountId, identityProviderId: identityProviderId) }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim.Users {
    public func list(
        cfResourceId: [String]? = nil,
        idpResourceId: [String]? = nil,
        username: String? = nil,
        email: String? = nil,
        name: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUsersResponse {
        try await self.contract.accounts.access.identityProviders.scim.users.list(
            accountId: self.accountId,
            identityProviderId: self.identityProviderId,
            CloudflareContracts1.Accounts.Access.IdentityProviders.Scim.Users.Request.ListQuery(
                cfResourceId: cfResourceId,
                idpResourceId: idpResourceId,
                username: username,
                email: email,
                name: name,
                page: page,
                perPage: perPage
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim {
    public struct Group: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identityProviderId: String
        package let groupId: String
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim {
    public func group(_ groupId: String) -> Cloudflare.Path.Account.Access.IdentityProvider.Scim.Group {
        .init(contract: contract, accountId: accountId, identityProviderId: identityProviderId, groupId: groupId)
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim.Group {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessScimGroupResponse {
        try await self.contract.accounts.access.identityProviders.scim.groups.get(accountId: self.accountId, identityProviderId: self.identityProviderId, groupId: self.groupId)
    }

    public func delete() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.access.identityProviders.scim.groups.delete(accountId: self.accountId, identityProviderId: self.identityProviderId, groupId: self.groupId)
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim {
    public struct User: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let identityProviderId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim {
    public func user(_ userId: String) -> Cloudflare.Path.Account.Access.IdentityProvider.Scim.User {
        .init(contract: contract, accountId: accountId, identityProviderId: identityProviderId, userId: userId)
    }
}

extension Cloudflare.Path.Account.Access.IdentityProvider.Scim.User {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserResponse {
        try await self.contract.accounts.access.identityProviders.scim.users.get(accountId: self.accountId, identityProviderId: self.identityProviderId, userId: self.userId)
    }

    public func delete() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.access.identityProviders.scim.users.delete(accountId: self.accountId, identityProviderId: self.identityProviderId, userId: self.userId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Grant: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let grantId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func grant(_ grantId: String) -> Cloudflare.Path.Account.Access.Grant { .init(contract: contract, accountId: accountId, grantId: grantId) }
}

extension Cloudflare.Path.Account.Access.Grant {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdpFederationGrantResponse {
        try await self.contract.accounts.access.idpFederationGrants.get(accountId: self.accountId, grantId: self.grantId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdpFederationGrantIdResponse {
        try await self.contract.accounts.access.idpFederationGrants.delete(accountId: self.accountId, grantId: self.grantId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func policy(_ policyId: String) -> Cloudflare.Path.Account.Access.Policy { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Access.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse11 {
        try await self.contract.accounts.access.policies.get(accountId: self.accountId, policyId: self.policyId)
    }

    public func replace(
        decision: CloudflareContracts1.Accounts.Access.Policies.Request.Replace.Decision,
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
        try await self.contract.accounts.access.policies.replace(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts1.Accounts.Access.Policies.Request.Replace(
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

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse4 {
        try await self.contract.accounts.access.policies.delete(accountId: self.accountId, policyId: self.policyId)
    }
}

extension Cloudflare.Path.Account.Access.Policy {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: String
    }
}

extension Cloudflare.Path.Account.Access.Policy {
    public var usage: Cloudflare.Path.Account.Access.Policy.Usage { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Access.Policy.Usage {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessUsageResponse {
        try await self.contract.accounts.access.policies.usage.get(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts1.Accounts.Access.Policies.Usage.Request.GetQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Access {
    public struct PolicyTest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyTestId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func policyTest(_ policyTestId: String) -> Cloudflare.Path.Account.Access.PolicyTest { .init(contract: contract, accountId: accountId, policyTestId: policyTestId) }
}

extension Cloudflare.Path.Account.Access.PolicyTest {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyUpdateResp {
        try await self.contract.accounts.access.policyTests.get(accountId: self.accountId, policyTestId: self.policyTestId)
    }
}

extension Cloudflare.Path.Account.Access.PolicyTest {
    public struct Users: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyTestId: String
    }
}

extension Cloudflare.Path.Account.Access.PolicyTest {
    public var users: Cloudflare.Path.Account.Access.PolicyTest.Users { .init(contract: contract, accountId: accountId, policyTestId: policyTestId) }
}

extension Cloudflare.Path.Account.Access.PolicyTest.Users {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        status: CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessPolicyUsersResp {
        try await self.contract.accounts.access.policyTests.users.list(
            accountId: self.accountId,
            policyTestId: self.policyTestId,
            CloudflareContracts1.Accounts.Access.PolicyTests.Users.Request.ListQuery(page: page, perPage: perPage, status: status)
        )
    }
}

extension Cloudflare.Path.Account.Access {
    public struct SamlCertSet: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let samlCertSetId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func samlCertSet(_ samlCertSetId: String) -> Cloudflare.Path.Account.Access.SamlCertSet { .init(contract: contract, accountId: accountId, samlCertSetId: samlCertSetId) }
}

extension Cloudflare.Path.Account.Access.SamlCertSet {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessCertificateSetResponse {
        try await self.contract.accounts.access.samlCertificates.get(accountId: self.accountId, samlCertSetId: self.samlCertSetId)
    }

    public func rotate() async throws(Cloudflare.Failure) -> Cloudflare.AccessCertificateSetResponse {
        try await self.contract.accounts.access.samlCertificates.rotate(accountId: self.accountId, samlCertSetId: self.samlCertSetId)
    }
}

extension Cloudflare.Path.Account.Access.SamlCertSet {
    public struct Pem: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let samlCertSetId: String
    }
}

extension Cloudflare.Path.Account.Access.SamlCertSet {
    public var pem: Cloudflare.Path.Account.Access.SamlCertSet.Pem { .init(contract: contract, accountId: accountId, samlCertSetId: samlCertSetId) }
}

extension Cloudflare.Path.Account.Access.SamlCertSet.Pem {
    public func get() async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.access.samlCertificates.pem.get(accountId: self.accountId, samlCertSetId: self.samlCertSetId).body
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts2.Accounts.Access.SamlCertificates.Pem.Reply.GetHeaders, [Byte]> {
        try await self.contract.accounts.access.samlCertificates.pem.get(accountId: self.accountId, samlCertSetId: self.samlCertSetId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct ServiceToken: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serviceTokenId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func serviceToken(_ serviceTokenId: String) -> Cloudflare.Path.Account.Access.ServiceToken { .init(contract: contract, accountId: accountId, serviceTokenId: serviceTokenId) }
}

extension Cloudflare.Path.Account.Access.ServiceToken {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2 {
        try await self.contract.accounts.access.serviceTokens.get(accountId: self.accountId, serviceTokenId: self.serviceTokenId)
    }

    public func replace(
        clientSecretVersion: Int64? = nil,
        duration: String? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2 {
        try await self.contract.accounts.access.serviceTokens.replace(
            accountId: self.accountId,
            serviceTokenId: self.serviceTokenId,
            CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Replace(
                clientSecretVersion: clientSecretVersion,
                duration: duration,
                enabled: enabled,
                name: name,
                previousClientSecretExpiresAt: previousClientSecretExpiresAt,
                tags: tags
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2 {
        try await self.contract.accounts.access.serviceTokens.delete(accountId: self.accountId, serviceTokenId: self.serviceTokenId)
    }

    public func refresh() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse2 {
        try await self.contract.accounts.access.serviceTokens.refresh(accountId: self.accountId, serviceTokenId: self.serviceTokenId)
    }

    public func rotate(previousClientSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessCreateResponse {
        try await self.contract.accounts.access.serviceTokens.rotate(
            accountId: self.accountId,
            serviceTokenId: self.serviceTokenId,
            CloudflareContracts2.Accounts.Access.ServiceTokens.Request.Rotate(previousClientSecretExpiresAt: previousClientSecretExpiresAt)
        )
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Tag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tagName: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func tag(_ tagName: String) -> Cloudflare.Path.Account.Access.Tag { .init(contract: contract, accountId: accountId, tagName: tagName) }
}

extension Cloudflare.Path.Account.Access.Tag {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse15 { try await self.contract.accounts.access.tags.get(accountId: self.accountId, tagName: self.tagName) }

    public func replace(
        name: String,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse15 {
        try await self.contract.accounts.access.tags.replace(
            accountId: self.accountId,
            tagName: self.tagName,
            CloudflareContracts2.Accounts.Access.Tags.Request.Replace(name: name, createdAt: createdAt, updatedAt: updatedAt)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessNameResponse { try await self.contract.accounts.access.tags.delete(accountId: self.accountId, tagName: self.tagName) }
}

extension Cloudflare.Path.Account.Access {
    public struct UserPopulation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userPopulationId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func userPopulation(_ userPopulationId: String) -> Cloudflare.Path.Account.Access.UserPopulation { .init(contract: contract, accountId: accountId, userPopulationId: userPopulationId) }
}

extension Cloudflare.Path.Account.Access.UserPopulation {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse5 {
        try await self.contract.accounts.access.userPopulations.get(accountId: self.accountId, userPopulationId: self.userPopulationId)
    }

    public func replace(name: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse5 {
        try await self.contract.accounts.access.userPopulations.replace(
            accountId: self.accountId,
            userPopulationId: self.userPopulationId,
            CloudflareContracts2.Accounts.Access.UserPopulations.Request.Replace(name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse {
        try await self.contract.accounts.access.userPopulations.delete(accountId: self.accountId, userPopulationId: self.userPopulationId)
    }
}

extension Cloudflare.Path.Account.Access.UserPopulation {
    public struct Users: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userPopulationId: String
    }
}

extension Cloudflare.Path.Account.Access.UserPopulation {
    public var users: Cloudflare.Path.Account.Access.UserPopulation.Users { .init(contract: contract, accountId: accountId, userPopulationId: userPopulationId) }
}

extension Cloudflare.Path.Account.Access.UserPopulation.Users {
    public func get(
        filter: String? = nil,
        startIndex: Int64? = nil,
        count: Int64? = nil,
        attributes: String? = nil,
        excludedAttributes: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserCollectionResponse {
        try await self.contract.accounts.access.userPopulations.users.get(
            accountId: self.accountId,
            userPopulationId: self.userPopulationId,
            CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.GetAccountIdUserPopulationIdQuery(
                filter: filter,
                startIndex: startIndex,
                count: count,
                attributes: attributes,
                excludedAttributes: excludedAttributes
            )
        )
    }

    public func create(
        active: Bool? = nil,
        displayName: String? = nil,
        emails: [Cloudflare.AccessScimEmail]? = nil,
        externalId: String? = nil,
        id: String? = nil,
        meta: Cloudflare.AccessScimMeta? = nil,
        name: Cloudflare.AccessScimName? = nil,
        schemas: [String]? = nil,
        userName: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserSingleResponse {
        try await self.contract.accounts.access.userPopulations.users.create(
            accountId: self.accountId,
            userPopulationId: self.userPopulationId,
            CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Create(
                active: active,
                displayName: displayName,
                emails: emails,
                externalId: externalId,
                id: id,
                meta: meta,
                name: name,
                schemas: schemas,
                userName: userName,
                additional: additional
            )
        )
    }
}
