public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_29
public import Cloudflare_Contracts_30
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let indexName: String
    }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex {
    public var list: Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex.List { .init(contract: contract, accountId: accountId, indexName: indexName) }
}

extension Cloudflare.Path.Account.Vectorize.V2.Index.MetadataIndex.List {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.V2.Indexes.MetadataIndex.List.Reply.Get {
        try await self.contract.accounts.vectorize.v2.indexes.metadataIndex.list.get(accountId: self.accountId, indexName: self.indexName)
    }
}

extension Cloudflare.Path.Account.Vectorize {
    public struct Index: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let indexName: String
    }
}

extension Cloudflare.Path.Account.Vectorize {
    public func index(_ indexName: String) -> Cloudflare.Path.Account.Vectorize.Index { .init(contract: contract, accountId: accountId, indexName: indexName) }
}

extension Cloudflare.Path.Account.Vectorize.Index {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Get {
        try await self.contract.accounts.vectorize.indexes.get(accountId: self.accountId, indexName: self.indexName)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(description: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Replace {
        try await self.contract.accounts.vectorize.indexes.replace(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Replace(description: description)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Delete {
        try await self.contract.accounts.vectorize.indexes.delete(accountId: self.accountId, indexName: self.indexName)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func deleteByIds(ids: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.DeleteByIds {
        try await self.contract.accounts.vectorize.indexes.deleteByIds(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.Indexes.Request.DeleteByIds(ids: ids)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getByIds(ids: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.GetByIds {
        try await self.contract.accounts.vectorize.indexes.getByIds(accountId: self.accountId, indexName: self.indexName, CloudflareContracts29.Accounts.Vectorize.Indexes.Request.GetByIds(ids: ids))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func insert(_ request: [Byte]) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Insert {
        try await self.contract.accounts.vectorize.indexes.insert(accountId: self.accountId, indexName: self.indexName, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func query(
        vector: [Double],
        filter: JSON? = nil,
        returnMetadata: Bool? = nil,
        returnValues: Bool? = nil,
        topK: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Query {
        try await self.contract.accounts.vectorize.indexes.query(
            accountId: self.accountId,
            indexName: self.indexName,
            CloudflareContracts29.Accounts.Vectorize.Indexes.Request.Query(vector: vector, filter: filter, returnMetadata: returnMetadata, returnValues: returnValues, topK: topK)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func upsert(_ request: [Byte]) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Vectorize.Indexes.Reply.Upsert {
        try await self.contract.accounts.vectorize.indexes.upsert(accountId: self.accountId, indexName: self.indexName, request)
    }
}

extension Cloudflare.Path.Account {
    public struct VulnScanner: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var vulnScanner: Cloudflare.Path.Account.VulnScanner { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.VulnScanner {
    public struct CredentialSets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public var credentialSets: Cloudflare.Path.Account.VulnScanner.CredentialSets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.VulnScanner.CredentialSets {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.List {
        try await self.contract.accounts.vulnScanner.credentialSets.list(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(name: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Create {
        try await self.contract.accounts.vulnScanner.credentialSets.create(accountId: self.accountId, CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public struct Scans: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public var scans: Cloudflare.Path.Account.VulnScanner.Scans { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.VulnScanner.Scans {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.List {
        try await self.contract.accounts.vulnScanner.scans.list(accountId: self.accountId, CloudflareContracts29.Accounts.VulnScanner.Scans.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(_ request: Cloudflare.VulnScannerCreateBolaScanRequest) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Create {
        try await self.contract.accounts.vulnScanner.scans.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public struct TargetEnvironments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public var targetEnvironments: Cloudflare.Path.Account.VulnScanner.TargetEnvironments { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.VulnScanner.TargetEnvironments {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Reply.List {
        try await self.contract.accounts.vulnScanner.targetEnvironments.list(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        name: String,
        target: Cloudflare.VulnScannerZoneTarget,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Reply.Create {
        try await self.contract.accounts.vulnScanner.targetEnvironments.create(
            accountId: self.accountId,
            CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Request.Create(name: name, target: target, description: description)
        )
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public struct CredentialSet: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public func credentialSet(_ credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.VulnScanner.CredentialSet {
        .init(contract: contract, accountId: accountId, credentialSetId: credentialSetId)
    }
}

extension Cloudflare.Path.Account.VulnScanner.CredentialSet {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Get {
        try await self.contract.accounts.vulnScanner.credentialSets.get(accountId: self.accountId, credentialSetId: self.credentialSetId)
    }

    public func replace(name: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Replace {
        try await self.contract.accounts.vulnScanner.credentialSets.replace(
            accountId: self.accountId,
            credentialSetId: self.credentialSetId,
            CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Replace(name: name)
        )
    }

    public func update(name: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Reply.Update {
        try await self.contract.accounts.vulnScanner.credentialSets.update(
            accountId: self.accountId,
            credentialSetId: self.credentialSetId,
            CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Request.Update(name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.VulnScannerEmptyResponse {
        try await self.contract.accounts.vulnScanner.credentialSets.delete(accountId: self.accountId, credentialSetId: self.credentialSetId)
    }
}

extension Cloudflare.Path.Account.VulnScanner.CredentialSet {
    public struct Credentials: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.VulnScanner.CredentialSet {
    public var credentials: Cloudflare.Path.Account.VulnScanner.CredentialSet.Credentials { .init(contract: contract, accountId: accountId, credentialSetId: credentialSetId) }
}

extension Cloudflare.Path.Account.VulnScanner.CredentialSet.Credentials {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.List {
        try await self.contract.accounts.vulnScanner.credentialSets.credentials.list(
            accountId: self.accountId,
            credentialSetId: self.credentialSetId,
            CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create.Location,
        locationName: String,
        name: String,
        value: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Create {
        try await self.contract.accounts.vulnScanner.credentialSets.credentials.create(
            accountId: self.accountId,
            credentialSetId: self.credentialSetId,
            CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Create(location: location, locationName: locationName, name: name, value: value)
        )
    }
}

extension Cloudflare.Path.Account.VulnScanner.CredentialSet {
    public struct Credential: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.VulnScanner.CredentialSet {
    public func credential(_ credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.VulnScanner.CredentialSet.Credential {
        .init(contract: contract, accountId: accountId, credentialSetId: credentialSetId, credentialId: credentialId)
    }
}

extension Cloudflare.Path.Account.VulnScanner.CredentialSet.Credential {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Get {
        try await self.contract.accounts.vulnScanner.credentialSets.credentials.get(accountId: self.accountId, credentialSetId: self.credentialSetId, credentialId: self.credentialId)
    }

    public func replace(
        location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace.Location,
        locationName: String,
        name: String,
        value: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Replace {
        try await self.contract.accounts.vulnScanner.credentialSets.credentials.replace(
            accountId: self.accountId,
            credentialSetId: self.credentialSetId,
            credentialId: self.credentialId,
            CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Replace(location: location, locationName: locationName, name: name, value: value)
        )
    }

    public func update(
        location: CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update.Location? = nil,
        locationName: String? = nil,
        name: String? = nil,
        value: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Reply.Update {
        try await self.contract.accounts.vulnScanner.credentialSets.credentials.update(
            accountId: self.accountId,
            credentialSetId: self.credentialSetId,
            credentialId: self.credentialId,
            CloudflareContracts29.Accounts.VulnScanner.CredentialSets.Credentials.Request.Update(location: location, locationName: locationName, name: name, value: value)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.VulnScannerEmptyResponse {
        try await self.contract.accounts.vulnScanner.credentialSets.credentials.delete(accountId: self.accountId, credentialSetId: self.credentialSetId, credentialId: self.credentialId)
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public struct Scan: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public func scan(_ scanId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.VulnScanner.Scan { .init(contract: contract, accountId: accountId, scanId: scanId) }
}

extension Cloudflare.Path.Account.VulnScanner.Scan {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Get {
        try await self.contract.accounts.vulnScanner.scans.get(accountId: self.accountId, scanId: self.scanId)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.Scans.Reply.Delete {
        try await self.contract.accounts.vulnScanner.scans.delete(accountId: self.accountId, scanId: self.scanId)
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public struct TargetEnvironment: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let targetEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.VulnScanner {
    public func targetEnvironment(_ targetEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.VulnScanner.TargetEnvironment {
        .init(contract: contract, accountId: accountId, targetEnvironmentId: targetEnvironmentId)
    }
}

extension Cloudflare.Path.Account.VulnScanner.TargetEnvironment {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Reply.Get {
        try await self.contract.accounts.vulnScanner.targetEnvironments.get(accountId: self.accountId, targetEnvironmentId: self.targetEnvironmentId)
    }

    public func replace(
        name: String,
        target: Cloudflare.VulnScannerZoneTarget,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Reply.Replace {
        try await self.contract.accounts.vulnScanner.targetEnvironments.replace(
            accountId: self.accountId,
            targetEnvironmentId: self.targetEnvironmentId,
            CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Request.Replace(name: name, target: target, description: description)
        )
    }

    public func update(
        description: String? = nil,
        name: String? = nil,
        target: Cloudflare.VulnScannerZoneTarget? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Reply.Update {
        try await self.contract.accounts.vulnScanner.targetEnvironments.update(
            accountId: self.accountId,
            targetEnvironmentId: self.targetEnvironmentId,
            CloudflareContracts29.Accounts.VulnScanner.TargetEnvironments.Request.Update(description: description, name: name, target: target)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.VulnScannerEmptyResponse {
        try await self.contract.accounts.vulnScanner.targetEnvironments.delete(accountId: self.accountId, targetEnvironmentId: self.targetEnvironmentId)
    }
}

extension Cloudflare.Path.Account {
    public struct WaitingRooms: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var waitingRooms: Cloudflare.Path.Account.WaitingRooms { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.WaitingRooms {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomResponseCollection {
        try await self.contract.accounts.waitingRooms.list(accountId: self.accountId, CloudflareContracts30.Accounts.WaitingRooms.Request.ListQuery(page: page, perPage: perPage))
    }
}

extension Cloudflare.Path.Account {
    public struct Wallets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var wallets: Cloudflare.Path.Account.Wallets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Wallets {
    public struct Activation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Wallets {
    public var activation: Cloudflare.Path.Account.Wallets.Activation { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Wallets.Activation {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationWalletsActivationResponse {
        try await self.contract.accounts.wallets.activation.create(accountId: self.accountId, CloudflareContracts30.Accounts.Wallets.Activation.Request.Create())
    }
}

extension Cloudflare.Path.Account {
    public struct Warp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var warp: Cloudflare.Path.Account.Warp { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Warp {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Warp {
    public func callAsFunction(_ tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Warp.Item { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.Warp.Item {
    public struct Hostnames: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Warp.Item {
    public var hostnames: Cloudflare.Path.Account.Warp.Item.Hostnames { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.Warp.Item.Hostnames {
    public func list(
        hostname: String? = nil,
        canonical: Bool? = nil,
        isDeleted: Bool? = nil,
        perPage: Int64? = nil,
        page: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseCollection {
        try await self.contract.accounts.warp.hostnames.list(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts30.Accounts.Warp.Hostnames.Request.ListQuery(hostname: hostname, canonical: canonical, isDeleted: isDeleted, perPage: perPage, page: page)
        )
    }

    public func create(hostname: String, canonical: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle {
        try await self.contract.accounts.warp.hostnames.create(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts30.Accounts.Warp.Hostnames.Request.Create(hostname: hostname, canonical: canonical)
        )
    }
}

extension Cloudflare.Path.Account.Warp.Item {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let hostnameId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Warp.Item {
    public func hostname(_ hostnameId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Warp.Item.Hostname {
        .init(contract: contract, accountId: accountId, tunnelId: tunnelId, hostnameId: hostnameId)
    }
}

extension Cloudflare.Path.Account.Warp.Item.Hostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle {
        try await self.contract.accounts.warp.hostnames.get(accountId: self.accountId, tunnelId: self.tunnelId, hostnameId: self.hostnameId)
    }

    public func update(canonical: Bool? = nil, hostname: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle {
        try await self.contract.accounts.warp.hostnames.update(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            hostnameId: self.hostnameId,
            CloudflareContracts30.Accounts.Warp.Hostnames.Request.Update(canonical: canonical, hostname: hostname)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle {
        try await self.contract.accounts.warp.hostnames.delete(accountId: self.accountId, tunnelId: self.tunnelId, hostnameId: self.hostnameId)
    }
}

extension Cloudflare.Path.Account {
    public struct WarpConnector: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var warpConnector: Cloudflare.Path.Account.WarpConnector { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.WarpConnector {
    public func list(
        name: String? = nil,
        isDeleted: Bool? = nil,
        existedAt: String? = nil,
        uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        wasActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        wasInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includePrefix: String? = nil,
        excludePrefix: String? = nil,
        status: CloudflareContracts30.Accounts.WarpConnector.Request.ListQuery.Status? = nil,
        perPage: Int64? = nil,
        page: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseCollection {
        try await self.contract.accounts.warpConnector.list(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.WarpConnector.Request.ListQuery(
                name: name,
                isDeleted: isDeleted,
                existedAt: existedAt,
                uuid: uuid,
                wasActiveAt: wasActiveAt,
                wasInactiveAt: wasInactiveAt,
                includePrefix: includePrefix,
                excludePrefix: excludePrefix,
                status: status,
                perPage: perPage,
                page: page
            )
        )
    }

    public func create(name: String, ha: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseSingle {
        try await self.contract.accounts.warpConnector.create(accountId: self.accountId, CloudflareContracts30.Accounts.WarpConnector.Request.Create(name: name, ha: ha))
    }
}
