public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Contracts_11
public import Cloudflare_Contracts_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_9
public import Coder
public import Email
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import JSON

extension Cloudflare.Path.Account.Access.UserPopulation {
    public struct User: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userPopulationId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Access.UserPopulation {
    public func user(_ userId: String) -> Cloudflare.Path.Account.Access.UserPopulation.User { .init(contract: contract, accountId: accountId, userPopulationId: userPopulationId, userId: userId) }
}

extension Cloudflare.Path.Account.Access.UserPopulation.User {
    public func get(attributes: String? = nil, excludedAttributes: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserSingleResponse {
        try await self.contract.accounts.access.userPopulations.users.get(
            accountId: self.accountId,
            userPopulationId: self.userPopulationId,
            userId: self.userId,
            CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.GetAccountIdUserPopulationIdUserIdQuery(attributes: attributes, excludedAttributes: excludedAttributes)
        )
    }

    public func replace(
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
        try await self.contract.accounts.access.userPopulations.users.replace(
            accountId: self.accountId,
            userPopulationId: self.userPopulationId,
            userId: self.userId,
            CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Replace(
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

    public func update(
        operations: [CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update.Operations],
        schemas: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessScimUserSingleResponse {
        try await self.contract.accounts.access.userPopulations.users.update(
            accountId: self.accountId,
            userPopulationId: self.userPopulationId,
            userId: self.userId,
            CloudflareContracts2.Accounts.Access.UserPopulations.Users.Request.Update(operations: operations, schemas: schemas)
        )
    }

    public func delete() async throws(Cloudflare.Failure) {
        try await self.contract.accounts.access.userPopulations.users.delete(accountId: self.accountId, userPopulationId: self.userPopulationId, userId: self.userId)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct User: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public func user(_ userId: String) -> Cloudflare.Path.Account.Access.User { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.Access.User {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleUserResponse { try await self.contract.accounts.access.users.get(accountId: self.accountId, userId: self.userId) }

    public func replace(email: Coder::Coder.Text<Email::Email.Address>, name: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleUserResponse {
        try await self.contract.accounts.access.users.replace(accountId: self.accountId, userId: self.userId, CloudflareContracts2.Accounts.Access.Users.Request.Replace(email: email, name: name))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessDeleteUserResponse {
        try await self.contract.accounts.access.users.delete(accountId: self.accountId, userId: self.userId)
    }
}

extension Cloudflare.Path.Account.Access.User {
    public struct ActiveSessions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Access.User {
    public var activeSessions: Cloudflare.Path.Account.Access.User.ActiveSessions { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.Access.User.ActiveSessions {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessActiveSessionsResponse {
        try await self.contract.accounts.access.users.activeSessions.list(accountId: self.accountId, userId: self.userId)
    }
}

extension Cloudflare.Path.Account.Access.User {
    public struct FailedLogins: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Access.User {
    public var failedLogins: Cloudflare.Path.Account.Access.User.FailedLogins { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.Access.User.FailedLogins {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessFailedLoginResponse {
        try await self.contract.accounts.access.users.failedLogins.list(accountId: self.accountId, userId: self.userId)
    }
}

extension Cloudflare.Path.Account.Access.User {
    public struct LastSeenIdentity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Access.User {
    public var lastSeenIdentity: Cloudflare.Path.Account.Access.User.LastSeenIdentity { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.Access.User.LastSeenIdentity {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessLastSeenIdentityResponse {
        try await self.contract.accounts.access.users.lastSeenIdentity.get(accountId: self.accountId, userId: self.userId)
    }
}

extension Cloudflare.Path.Account.Access.User {
    public struct MfaAuthenticators: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Access.User {
    public var mfaAuthenticators: Cloudflare.Path.Account.Access.User.MfaAuthenticators { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.Access.User.MfaAuthenticators {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
        package let authenticatorId: String
    }
}

extension Cloudflare.Path.Account.Access.User.MfaAuthenticators {
    public func callAsFunction(_ authenticatorId: String) -> Cloudflare.Path.Account.Access.User.MfaAuthenticators.Item {
        .init(contract: contract, accountId: accountId, userId: userId, authenticatorId: authenticatorId)
    }
}

extension Cloudflare.Path.Account.Access.User.MfaAuthenticators.Item {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessDeleteAuthenticatorResponse {
        try await self.contract.accounts.access.users.mfaAuthenticators.delete(accountId: self.accountId, userId: self.userId, authenticatorId: self.authenticatorId)
    }
}

extension Cloudflare.Path.Account.Access.User {
    public struct Passkeys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Cloudflare.Path.Account.Access.User {
    public var passkeys: Cloudflare.Path.Account.Access.User.Passkeys { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.Access.User.Passkeys {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
        package let authenticatorId: String
    }
}

extension Cloudflare.Path.Account.Access.User.Passkeys {
    public func callAsFunction(_ authenticatorId: String) -> Cloudflare.Path.Account.Access.User.Passkeys.Item {
        .init(contract: contract, accountId: accountId, userId: userId, authenticatorId: authenticatorId)
    }
}

extension Cloudflare.Path.Account.Access.User.Passkeys.Item {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AccessDeleteAuthenticatorResponse {
        try await self.contract.accounts.access.users.passkeys.delete(accountId: self.accountId, userId: self.userId, authenticatorId: self.authenticatorId)
    }
}

extension Cloudflare.Path.Account.Access.User {
    public struct Nonce: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: String
        package let nonce: String
    }
}

extension Cloudflare.Path.Account.Access.User {
    public func nonce(_ nonce: String) -> Cloudflare.Path.Account.Access.User.Nonce { .init(contract: contract, accountId: accountId, userId: userId, nonce: nonce) }
}

extension Cloudflare.Path.Account.Access.User.Nonce {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AccessActiveSessionResponse {
        try await self.contract.accounts.access.users.activeSessions.get(accountId: self.accountId, userId: self.userId, nonce: self.nonce)
    }
}

extension Cloudflare.Path.Account {
    public struct Addressing: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var addressing: Cloudflare.Path.Account.Addressing { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Addressing {
    public struct AddressMaps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public var addressMaps: Cloudflare.Path.Account.Addressing.AddressMaps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Addressing.AddressMaps {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollection3 { try await self.contract.accounts.addressing.addressMaps.list(accountId: self.accountId) }

    public func create(
        description: String? = nil,
        enabled: Bool? = nil,
        ips: [String]? = nil,
        memberships: [Cloudflare.AddressingAddressMapsMembershipRequest]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingFullResponse {
        try await self.contract.accounts.addressing.addressMaps.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.Addressing.AddressMaps.Request.Create(description: description, enabled: enabled, ips: ips, memberships: memberships)
        )
    }
}

extension Cloudflare.Path.Account.Addressing {
    public struct Leases: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public var leases: Cloudflare.Path.Account.Addressing.Leases { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Addressing.Leases {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollection4 { try await self.contract.accounts.addressing.leases.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Addressing {
    public struct LoaDocuments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public var loaDocuments: Cloudflare.Path.Account.Addressing.LoaDocuments { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Addressing.LoaDocuments {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AddressingLoaDocumentCollection { try await self.contract.accounts.addressing.loaDocuments.list(accountId: self.accountId) }

    public func create(loaDocument: HTTP.Body.Multipart.File) async throws(Cloudflare.Failure) -> Cloudflare.AddressingLoaUploadResponse {
        try await self.contract.accounts.addressing.loaDocuments.create(accountId: self.accountId, CloudflareContracts11.Accounts.Addressing.LoaDocuments.Request.Create(loaDocument: loaDocument))
    }
}

extension Cloudflare.Path.Account.Addressing {
    public struct Prefixes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public var prefixes: Cloudflare.Path.Account.Addressing.Prefixes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Addressing.Prefixes {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollection { try await self.contract.accounts.addressing.prefixes.list(accountId: self.accountId) }

    public func create(
        asn: Int64,
        cidr: String,
        delegateLoaCreation: Bool? = nil,
        description: String? = nil,
        loaDocumentId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse {
        try await self.contract.accounts.addressing.prefixes.create(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.Addressing.Prefixes.Request.Create(asn: asn, cidr: cidr, delegateLoaCreation: delegateLoaCreation, description: description, loaDocumentId: loaDocumentId)
        )
    }
}

extension Cloudflare.Path.Account.Addressing {
    public struct RegionalHostnames: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public var regionalHostnames: Cloudflare.Path.Account.Addressing.RegionalHostnames { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Addressing.RegionalHostnames {
    public struct Regions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Addressing.RegionalHostnames {
    public var regions: Cloudflare.Path.Account.Addressing.RegionalHostnames.Regions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Addressing.RegionalHostnames.Regions {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List {
        try await self.contract.accounts.addressing.regionalHostnames.regions.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Addressing {
    public struct Services: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public var services: Cloudflare.Path.Account.Addressing.Services { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Addressing.Services {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.Services.Reply.List {
        try await self.contract.accounts.addressing.services.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Addressing {
    public struct AddressMap: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressMapId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public func addressMap(_ addressMapId: String) -> Cloudflare.Path.Account.Addressing.AddressMap { .init(contract: contract, accountId: accountId, addressMapId: addressMapId) }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AddressingFullResponse {
        try await self.contract.accounts.addressing.addressMaps.get(accountId: self.accountId, addressMapId: self.addressMapId)
    }

    public func update(defaultSni: String? = nil, description: String? = nil, enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse3 {
        try await self.contract.accounts.addressing.addressMaps.update(
            accountId: self.accountId,
            addressMapId: self.addressMapId,
            CloudflareContracts11.Accounts.Addressing.AddressMaps.Request.Update(defaultSni: defaultSni, description: description, enabled: enabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.delete(accountId: self.accountId, addressMapId: self.addressMapId)
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public struct Accounts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressMapId: String
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public var accounts: Cloudflare.Path.Account.Addressing.AddressMap.Accounts { .init(contract: contract, accountId: accountId, addressMapId: addressMapId) }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public struct Ips: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressMapId: String
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public var ips: Cloudflare.Path.Account.Addressing.AddressMap.Ips { .init(contract: contract, accountId: accountId, addressMapId: addressMapId) }
}

extension Cloudflare.Path.Account.Addressing.AddressMap.Ips {
    public func create(ips: [String]) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.ips.create(
            accountId: self.accountId,
            addressMapId: self.addressMapId,
            CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Request.Create(ips: ips)
        )
    }

    public func delete(ips: [String]) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.ips.delete(
            accountId: self.accountId,
            addressMapId: self.addressMapId,
            CloudflareContracts11.Accounts.Addressing.AddressMaps.Ips.Request.DeleteAccountIdAddressMapIdRequest(ips: ips)
        )
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public struct Zones: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressMapId: String
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public var zones: Cloudflare.Path.Account.Addressing.AddressMap.Zones { .init(contract: contract, accountId: accountId, addressMapId: addressMapId) }
}

extension Cloudflare.Path.Account.Addressing.AddressMap.Zones {
    public func create(zones: [String]) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.zones.create(
            accountId: self.accountId,
            addressMapId: self.addressMapId,
            CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Request.Create(zones: zones)
        )
    }

    public func delete(zones: [String]) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.zones.delete(
            accountId: self.accountId,
            addressMapId: self.addressMapId,
            CloudflareContracts11.Accounts.Addressing.AddressMaps.Zones.Request.DeleteAccountIdAddressMapIdRequest(zones: zones)
        )
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public struct MemberAccount: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressMapId: String
        package let memberAccountId: String
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public func memberAccount(_ memberAccountId: String) -> Cloudflare.Path.Account.Addressing.AddressMap.MemberAccount {
        .init(contract: contract, accountId: accountId, addressMapId: addressMapId, memberAccountId: memberAccountId)
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap.MemberAccount {
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.accounts.replace(accountId: self.accountId, addressMapId: self.addressMapId, memberAccountId: self.memberAccountId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.accounts.delete(accountId: self.accountId, addressMapId: self.addressMapId, memberAccountId: self.memberAccountId)
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public struct IpAddress: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressMapId: String
        package let ipAddress: String
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public func ipAddress(_ ipAddress: String) -> Cloudflare.Path.Account.Addressing.AddressMap.IpAddress {
        .init(contract: contract, accountId: accountId, addressMapId: addressMapId, ipAddress: ipAddress)
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap.IpAddress {
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.ips.replace(accountId: self.accountId, addressMapId: self.addressMapId, ipAddress: self.ipAddress)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.ips.delete(accountId: self.accountId, addressMapId: self.addressMapId, ipAddress: self.ipAddress)
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public struct MemberZone: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressMapId: String
        package let memberZoneId: String
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap {
    public func memberZone(_ memberZoneId: String) -> Cloudflare.Path.Account.Addressing.AddressMap.MemberZone {
        .init(contract: contract, accountId: accountId, addressMapId: addressMapId, memberZoneId: memberZoneId)
    }
}

extension Cloudflare.Path.Account.Addressing.AddressMap.MemberZone {
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.zones.replace(accountId: self.accountId, addressMapId: self.addressMapId, memberZoneId: self.memberZoneId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCollection {
        try await self.contract.accounts.addressing.addressMaps.zones.delete(accountId: self.accountId, addressMapId: self.addressMapId, memberZoneId: self.memberZoneId)
    }
}

extension Cloudflare.Path.Account.Addressing {
    public struct LoaDocument: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let loaDocumentId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public func loaDocument(_ loaDocumentId: String) -> Cloudflare.Path.Account.Addressing.LoaDocument { .init(contract: contract, accountId: accountId, loaDocumentId: loaDocumentId) }
}

extension Cloudflare.Path.Account.Addressing.LoaDocument {
    public struct Download: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let loaDocumentId: String
    }
}

extension Cloudflare.Path.Account.Addressing.LoaDocument {
    public var download: Cloudflare.Path.Account.Addressing.LoaDocument.Download { .init(contract: contract, accountId: accountId, loaDocumentId: loaDocumentId) }
}

extension Cloudflare.Path.Account.Addressing.LoaDocument.Download {
    public func get() async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.addressing.loaDocuments.download.get(accountId: self.accountId, loaDocumentId: self.loaDocumentId)
    }
}
