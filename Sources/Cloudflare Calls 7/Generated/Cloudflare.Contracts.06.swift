public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_27
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Account.SecondaryDns {
    public struct Acls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public var acls: Cloudflare.Path.Account.SecondaryDns.Acls { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecondaryDns.Acls {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsResponseCollection3 { try await self.contract.accounts.secondaryDns.acls.list(accountId: self.accountId) }

    public func create(ipRange: String, name: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse3 {
        try await self.contract.accounts.secondaryDns.acls.create(accountId: self.accountId, CloudflareContracts27.Accounts.SecondaryDns.Acls.Request.Create(ipRange: ipRange, name: name))
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public struct Peers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public var peers: Cloudflare.Path.Account.SecondaryDns.Peers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecondaryDns.Peers {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsResponseCollection2 { try await self.contract.accounts.secondaryDns.peers.list(accountId: self.accountId) }

    public func create(name: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse2 {
        try await self.contract.accounts.secondaryDns.peers.create(accountId: self.accountId, CloudflareContracts27.Accounts.SecondaryDns.Peers.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public struct Tsigs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public var tsigs: Cloudflare.Path.Account.SecondaryDns.Tsigs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecondaryDns.Tsigs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsResponseCollection { try await self.contract.accounts.secondaryDns.tsigs.list(accountId: self.accountId) }

    public func create(algo: String, id: String, name: String, secret: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse {
        try await self.contract.accounts.secondaryDns.tsigs.create(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request.Create(algo: algo, id: id, name: name, secret: secret)
        )
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public struct Acl: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let aclId: String
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public func acl(_ aclId: String) -> Cloudflare.Path.Account.SecondaryDns.Acl { .init(contract: contract, accountId: accountId, aclId: aclId) }
}

extension Cloudflare.Path.Account.SecondaryDns.Acl {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse3 {
        try await self.contract.accounts.secondaryDns.acls.get(accountId: self.accountId, aclId: self.aclId)
    }

    public func replace(id: String, ipRange: String, name: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse3 {
        try await self.contract.accounts.secondaryDns.acls.replace(
            accountId: self.accountId,
            aclId: self.aclId,
            CloudflareContracts27.Accounts.SecondaryDns.Acls.Request.Replace(id: id, ipRange: ipRange, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse3 {
        try await self.contract.accounts.secondaryDns.acls.delete(accountId: self.accountId, aclId: self.aclId)
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public struct Peer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let peerId: String
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public func peer(_ peerId: String) -> Cloudflare.Path.Account.SecondaryDns.Peer { .init(contract: contract, accountId: accountId, peerId: peerId) }
}

extension Cloudflare.Path.Account.SecondaryDns.Peer {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse2 {
        try await self.contract.accounts.secondaryDns.peers.get(accountId: self.accountId, peerId: self.peerId)
    }

    public func replace(
        id: String,
        name: String,
        ip: String? = nil,
        ixfrEnable: Bool? = nil,
        port: Int64? = nil,
        tsigId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse2 {
        try await self.contract.accounts.secondaryDns.peers.replace(
            accountId: self.accountId,
            peerId: self.peerId,
            CloudflareContracts27.Accounts.SecondaryDns.Peers.Request.Replace(id: id, name: name, ip: ip, ixfrEnable: ixfrEnable, port: port, tsigId: tsigId)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse3 {
        try await self.contract.accounts.secondaryDns.peers.delete(accountId: self.accountId, peerId: self.peerId)
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public struct Tsig: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tsigId: String
    }
}

extension Cloudflare.Path.Account.SecondaryDns {
    public func tsig(_ tsigId: String) -> Cloudflare.Path.Account.SecondaryDns.Tsig { .init(contract: contract, accountId: accountId, tsigId: tsigId) }
}

extension Cloudflare.Path.Account.SecondaryDns.Tsig {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse {
        try await self.contract.accounts.secondaryDns.tsigs.get(accountId: self.accountId, tsigId: self.tsigId)
    }

    public func replace(algo: String, id: String, name: String, secret: String) async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsSingleResponse {
        try await self.contract.accounts.secondaryDns.tsigs.replace(
            accountId: self.accountId,
            tsigId: self.tsigId,
            CloudflareContracts27.Accounts.SecondaryDns.Tsigs.Request.Replace(algo: algo, id: id, name: name, secret: secret)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SecondaryDnsIdResponse2 {
        try await self.contract.accounts.secondaryDns.tsigs.delete(accountId: self.accountId, tsigId: self.tsigId)
    }
}

extension Cloudflare.Path.Account {
    public struct SecretsStore: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var secretsStore: Cloudflare.Path.Account.SecretsStore { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecretsStore {
    public struct Quota: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecretsStore {
    public var quota: Cloudflare.Path.Account.SecretsStore.Quota { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecretsStore.Quota {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreQuotaResponse { try await self.contract.accounts.secretsStore.quota.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.SecretsStore {
    public struct Stores: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecretsStore {
    public var stores: Cloudflare.Path.Account.SecretsStore.Stores { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecretsStore.Stores {
    public func list(
        direction: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery.Order? = nil,
        search: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreStoresResponseCollection {
        try await self.contract.accounts.secretsStore.stores.list(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.SecretsStore.Stores.Request.ListQuery(direction: direction, page: page, perPage: perPage, order: order, search: search)
        )
    }

    public func create(name: String) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreStoreResponse {
        try await self.contract.accounts.secretsStore.stores.create(accountId: self.accountId, CloudflareContracts27.Accounts.SecretsStore.Stores.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.SecretsStore {
    public struct Store: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let storeId: String
    }
}

extension Cloudflare.Path.Account.SecretsStore {
    public func store(_ storeId: String) -> Cloudflare.Path.Account.SecretsStore.Store { .init(contract: contract, accountId: accountId, storeId: storeId) }
}

extension Cloudflare.Path.Account.SecretsStore.Store {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreStoreResponse {
        try await self.contract.accounts.secretsStore.stores.get(accountId: self.accountId, storeId: self.storeId)
    }

    public func delete(force: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreDeleteResponse {
        try await self.contract.accounts.secretsStore.stores.delete(
            accountId: self.accountId,
            storeId: self.storeId,
            CloudflareContracts27.Accounts.SecretsStore.Stores.Request.DeleteQuery(force: force)
        )
    }
}

extension Cloudflare.Path.Account.SecretsStore.Store {
    public struct Secrets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let storeId: String
    }
}

extension Cloudflare.Path.Account.SecretsStore.Store {
    public var secrets: Cloudflare.Path.Account.SecretsStore.Store.Secrets { .init(contract: contract, accountId: accountId, storeId: storeId) }
}

extension Cloudflare.Path.Account.SecretsStore.Store.Secrets {
    public func list(
        direction: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        order: CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Order? = nil,
        scopes: Cloudflare.Joined<CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery.Scopes>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretsResponseCollection {
        try await self.contract.accounts.secretsStore.stores.secrets.list(
            accountId: self.accountId,
            storeId: self.storeId,
            CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.ListQuery(direction: direction, page: page, perPage: perPage, search: search, order: order, scopes: scopes)
        )
    }

    public func create(_ request: [Cloudflare.SecretsStoreCreateSecretObject]) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretsResponseCollection {
        try await self.contract.accounts.secretsStore.stores.secrets.create(accountId: self.accountId, storeId: self.storeId, request)
    }

    public func delete(ids: [String]) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreDeleteResponse {
        try await self.contract.accounts.secretsStore.stores.secrets.delete(
            accountId: self.accountId,
            storeId: self.storeId,
            CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.DeleteAccountIdStoreIdRequest(ids: ids)
        )
    }
}

extension Cloudflare.Path.Account.SecretsStore.Store {
    public struct Secret: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let storeId: String
        package let secretId: String
    }
}

extension Cloudflare.Path.Account.SecretsStore.Store {
    public func secret(_ secretId: String) -> Cloudflare.Path.Account.SecretsStore.Store.Secret { .init(contract: contract, accountId: accountId, storeId: storeId, secretId: secretId) }
}

extension Cloudflare.Path.Account.SecretsStore.Store.Secret {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretResponse {
        try await self.contract.accounts.secretsStore.stores.secrets.get(accountId: self.accountId, storeId: self.storeId, secretId: self.secretId)
    }

    public func update(
        comment: String? = nil,
        scopes: [CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update.Scopes]? = nil,
        value: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretResponse {
        try await self.contract.accounts.secretsStore.stores.secrets.update(
            accountId: self.accountId,
            storeId: self.storeId,
            secretId: self.secretId,
            CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Update(comment: comment, scopes: scopes, value: value)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreDeleteResponse {
        try await self.contract.accounts.secretsStore.stores.secrets.delete(accountId: self.accountId, storeId: self.storeId, secretId: self.secretId)
    }

    public func duplicate(
        name: String,
        comment: String? = nil,
        scopes: [CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Duplicate.Scopes]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecretsStoreSecretResponse {
        try await self.contract.accounts.secretsStore.stores.secrets.duplicate(
            accountId: self.accountId,
            storeId: self.storeId,
            secretId: self.secretId,
            CloudflareContracts27.Accounts.SecretsStore.Stores.Secrets.Request.Duplicate(name: name, comment: comment, scopes: scopes)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct SecurityCenter: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var securityCenter: Cloudflare.Path.Account.SecurityCenter { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public struct Insights: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter {
    public var insights: Cloudflare.Path.Account.SecurityCenter.Insights { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public func get(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.Source]? = nil,
        severity: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.Insights.Reply.Get {
        try await self.contract.accounts.securityCenter.insights.get(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.SecurityCenter.Insights.Request.GetQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq,
                page: page,
                perPage: perPage
            )
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public struct AuditLog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public var auditLog: Cloudflare.Path.Account.SecurityCenter.Insights.AuditLog { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights.AuditLog {
    public func list(
        perPage: Int64? = nil,
        cursor: String? = nil,
        fieldChanged: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.FieldChanged? = nil,
        changedBy: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse {
        try await self.contract.accounts.securityCenter.insights.auditLog.list(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.SecurityCenter.Insights.AuditLog.Request.ListAccountIdQuery(
                perPage: perPage,
                cursor: cursor,
                fieldChanged: fieldChanged,
                changedBy: changedBy,
                since: since,
                before: before,
                order: order
            )
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public struct Class: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public var `class`: Cloudflare.Path.Account.SecurityCenter.Insights.Class { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights.Class {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.accounts.securityCenter.insights.`class`.list(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.SecurityCenter.Insights.Class.Request.ListQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq
            )
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public struct PartnerCount: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public var partnerCount: Cloudflare.Path.Account.SecurityCenter.Insights.PartnerCount { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights.PartnerCount {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerInsightCountResponse {
        try await self.contract.accounts.securityCenter.insights.partnerCount.get(accountId: self.accountId, CloudflareContracts27.Accounts.SecurityCenter.Insights.PartnerCount.Request.GetQuery())
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public struct Scans: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public var scans: Cloudflare.Path.Account.SecurityCenter.Insights.Scans { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights.Scans {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Get {
        try await self.contract.accounts.securityCenter.insights.scans.get(accountId: self.accountId)
    }

    public func create(_ request: Cloudflare.SecurityCenterNewScanRequest) async throws(Cloudflare.Failure) -> CloudflareContracts27.Accounts.SecurityCenter.Insights.Scans.Reply.Create {
        try await self.contract.accounts.securityCenter.insights.scans.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public struct Severity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public var severity: Cloudflare.Path.Account.SecurityCenter.Insights.Severity { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights.Severity {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.accounts.securityCenter.insights.severity.list(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.SecurityCenter.Insights.Severity.Request.ListQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq
            )
        )
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public struct TypeStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights {
    public var type: Cloudflare.Path.Account.SecurityCenter.Insights.TypeStep { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.SecurityCenter.Insights.TypeStep {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.accounts.securityCenter.insights.typeValue.list(
            accountId: self.accountId,
            CloudflareContracts27.Accounts.SecurityCenter.Insights.TypeValue.Request.ListQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq
            )
        )
    }
}
