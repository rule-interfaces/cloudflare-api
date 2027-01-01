public import Cloudflare_Calls_1
public import Cloudflare_Contracts_11
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_6

extension Cloudflare.Path.Account.Addressing {
    public struct Prefix: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
    }
}

extension Cloudflare.Path.Account.Addressing {
    public func prefix(_ prefixId: String) -> Cloudflare.Path.Account.Addressing.Prefix { .init(contract: contract, accountId: accountId, prefixId: prefixId) }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse {
        try await self.contract.accounts.addressing.prefixes.get(accountId: self.accountId, prefixId: self.prefixId)
    }

    public func update(description: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse {
        try await self.contract.accounts.addressing.prefixes.update(
            accountId: self.accountId,
            prefixId: self.prefixId,
            CloudflareContracts11.Accounts.Addressing.Prefixes.Request.Update(description: description)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseSingle {
        try await self.contract.accounts.addressing.prefixes.delete(accountId: self.accountId, prefixId: self.prefixId)
    }

    public func validate() async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse {
        try await self.contract.accounts.addressing.prefixes.validate(accountId: self.accountId, prefixId: self.prefixId)
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public struct Bgp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public var bgp: Cloudflare.Path.Account.Addressing.Prefix.Bgp { .init(contract: contract, accountId: accountId, prefixId: prefixId) }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp {
    public struct Prefixes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp {
    public var prefixes: Cloudflare.Path.Account.Addressing.Prefix.Bgp.Prefixes { .init(contract: contract, accountId: accountId, prefixId: prefixId) }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp.Prefixes {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollectionBgp {
        try await self.contract.accounts.addressing.prefixes.bgp.prefixes.list(accountId: self.accountId, prefixId: self.prefixId)
    }

    public func create(cidr: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponseBgp {
        try await self.contract.accounts.addressing.prefixes.bgp.prefixes.create(
            accountId: self.accountId,
            prefixId: self.prefixId,
            CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Create(cidr: cidr)
        )
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp {
    public var status: Cloudflare.Path.Account.Addressing.Prefix.Bgp.Status { .init(contract: contract, accountId: accountId, prefixId: prefixId) }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp.Status {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AddressingAdvertisedResponse {
        try await self.contract.accounts.addressing.prefixes.bgp.status.get(accountId: self.accountId, prefixId: self.prefixId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(advertised: Bool) async throws(Cloudflare.Failure) -> Cloudflare.AddressingAdvertisedResponse {
        try await self.contract.accounts.addressing.prefixes.bgp.status.update(
            accountId: self.accountId,
            prefixId: self.prefixId,
            CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Request.Update(advertised: advertised)
        )
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp {
    public struct BgpPrefix: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
        package let bgpPrefixId: String
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp {
    public func bgpPrefix(_ bgpPrefixId: String) -> Cloudflare.Path.Account.Addressing.Prefix.Bgp.BgpPrefix {
        .init(contract: contract, accountId: accountId, prefixId: prefixId, bgpPrefixId: bgpPrefixId)
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bgp.BgpPrefix {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponseBgp {
        try await self.contract.accounts.addressing.prefixes.bgp.prefixes.get(accountId: self.accountId, prefixId: self.prefixId, bgpPrefixId: self.bgpPrefixId)
    }

    public func update(
        asnPrependCount: Int64? = nil,
        autoAdvertiseWithdraw: Bool? = nil,
        onDemand: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Update.OnDemand? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponseBgp {
        try await self.contract.accounts.addressing.prefixes.bgp.prefixes.update(
            accountId: self.accountId,
            prefixId: self.prefixId,
            bgpPrefixId: self.bgpPrefixId,
            CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Update(asnPrependCount: asnPrependCount, autoAdvertiseWithdraw: autoAdvertiseWithdraw, onDemand: onDemand)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCommon {
        try await self.contract.accounts.addressing.prefixes.bgp.prefixes.delete(accountId: self.accountId, prefixId: self.prefixId, bgpPrefixId: self.bgpPrefixId)
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public struct Bindings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public var bindings: Cloudflare.Path.Account.Addressing.Prefix.Bindings { .init(contract: contract, accountId: accountId, prefixId: prefixId) }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Bindings {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.List {
        try await self.contract.accounts.addressing.prefixes.bindings.list(accountId: self.accountId, prefixId: self.prefixId)
    }

    public func create(cidr: String, serviceId: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Create {
        try await self.contract.accounts.addressing.prefixes.bindings.create(
            accountId: self.accountId,
            prefixId: self.prefixId,
            CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Request.Create(cidr: cidr, serviceId: serviceId)
        )
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public struct Delegations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public var delegations: Cloudflare.Path.Account.Addressing.Prefix.Delegations { .init(contract: contract, accountId: accountId, prefixId: prefixId) }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Delegations {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollection2 {
        try await self.contract.accounts.addressing.prefixes.delegations.list(accountId: self.accountId, prefixId: self.prefixId)
    }

    public func create(cidr: String, delegatedAccountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse2 {
        try await self.contract.accounts.addressing.prefixes.delegations.create(
            accountId: self.accountId,
            prefixId: self.prefixId,
            CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Request.Create(cidr: cidr, delegatedAccountId: delegatedAccountId)
        )
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public struct Binding: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
        package let bindingId: String
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public func binding(_ bindingId: String) -> Cloudflare.Path.Account.Addressing.Prefix.Binding { .init(contract: contract, accountId: accountId, prefixId: prefixId, bindingId: bindingId) }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Binding {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Get {
        try await self.contract.accounts.addressing.prefixes.bindings.get(accountId: self.accountId, prefixId: self.prefixId, bindingId: self.bindingId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCommon {
        try await self.contract.accounts.addressing.prefixes.bindings.delete(accountId: self.accountId, prefixId: self.prefixId, bindingId: self.bindingId)
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public struct Delegation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let prefixId: String
        package let delegationId: String
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix {
    public func delegation(_ delegationId: String) -> Cloudflare.Path.Account.Addressing.Prefix.Delegation {
        .init(contract: contract, accountId: accountId, prefixId: prefixId, delegationId: delegationId)
    }
}

extension Cloudflare.Path.Account.Addressing.Prefix.Delegation {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AddressingIdResponse {
        try await self.contract.accounts.addressing.prefixes.delegations.delete(accountId: self.accountId, prefixId: self.prefixId, delegationId: self.delegationId)
    }
}

extension Cloudflare.Path.Account {
    public struct AgentMemory: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var agentMemory: Cloudflare.Path.Account.AgentMemory { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AgentMemory {
    public struct Namespaces: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AgentMemory {
    public var namespaces: Cloudflare.Path.Account.AgentMemory.Namespaces { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AgentMemory.Namespaces {
    public func list(
        perPage: Int64? = nil,
        order: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery.Direction? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Reply.List {
        try await self.contract.accounts.agentMemory.namespaces.list(
            accountId: self.accountId,
            CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.ListQuery(perPage: perPage, order: order, direction: direction, cursor: cursor)
        )
    }

    public func create(name: String) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceCreateReply {
        try await self.contract.accounts.agentMemory.namespaces.create(accountId: self.accountId, CloudflareContracts11.Accounts.AgentMemory.Namespaces.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.AgentMemory {
    public struct Namespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceName: String
    }
}

extension Cloudflare.Path.Account.AgentMemory {
    public func namespace(_ namespaceName: String) -> Cloudflare.Path.Account.AgentMemory.Namespace { .init(contract: contract, accountId: accountId, namespaceName: namespaceName) }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceCreateReply {
        try await self.contract.accounts.agentMemory.namespaces.get(accountId: self.accountId, namespaceName: self.namespaceName)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceDeleteReply {
        try await self.contract.accounts.agentMemory.namespaces.delete(accountId: self.accountId, namespaceName: self.namespaceName)
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace {
    public struct Profiles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceName: String
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace {
    public var profiles: Cloudflare.Path.Account.AgentMemory.Namespace.Profiles { .init(contract: contract, accountId: accountId, namespaceName: namespaceName) }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profiles {
    public func list(perPage: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.List {
        try await self.contract.accounts.agentMemory.namespaces.profiles.list(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.ListQuery(perPage: perPage, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceName: String
        package let profileName: String
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace {
    public func profile(_ profileName: String) -> Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
        .init(contract: contract, accountId: accountId, namespaceName: namespaceName, profileName: profileName)
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceDeleteReply {
        try await self.contract.accounts.agentMemory.namespaces.profiles.delete(accountId: self.accountId, namespaceName: self.namespaceName, profileName: self.profileName)
    }

    public func ingest(
        messages: [CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest.Messages],
        sessionId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceDeleteReply {
        try await self.contract.accounts.agentMemory.namespaces.profiles.ingest(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            profileName: self.profileName,
            CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Ingest(messages: messages, sessionId: sessionId)
        )
    }

    public func recall(
        query: String,
        referenceDate: String? = nil,
        responseLength: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.ResponseLength? = nil,
        thinkingLevel: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall.ThinkingLevel? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Recall {
        try await self.contract.accounts.agentMemory.namespaces.profiles.recall(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            profileName: self.profileName,
            CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Recall(query: query, referenceDate: referenceDate, responseLength: responseLength, thinkingLevel: thinkingLevel)
        )
    }

    public func remember(content: String, sessionId: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryMemoryGetReply {
        try await self.contract.accounts.agentMemory.namespaces.profiles.remember(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            profileName: self.profileName,
            CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Remember(content: content, sessionId: sessionId)
        )
    }

    public func summary(sessionId: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Reply.Summary {
        try await self.contract.accounts.agentMemory.namespaces.profiles.summary(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            profileName: self.profileName,
            CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Request.Summary(sessionId: sessionId)
        )
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public struct Memories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceName: String
        package let profileName: String
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public var memories: Cloudflare.Path.Account.AgentMemory.Namespace.Profile.Memories { .init(contract: contract, accountId: accountId, namespaceName: namespaceName, profileName: profileName) }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile.Memories {
    public func list(
        perPage: Int64? = nil,
        cursor: String? = nil,
        sessionId: String? = nil,
        type: CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request.ListQuery.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Reply.List {
        try await self.contract.accounts.agentMemory.namespaces.profiles.memories.list(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            profileName: self.profileName,
            CloudflareContracts11.Accounts.AgentMemory.Namespaces.Profiles.Memories.Request.ListQuery(perPage: perPage, cursor: cursor, sessionId: sessionId, type: type)
        )
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public struct Sessions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceName: String
        package let profileName: String
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public var sessions: Cloudflare.Path.Account.AgentMemory.Namespace.Profile.Sessions { .init(contract: contract, accountId: accountId, namespaceName: namespaceName, profileName: profileName) }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public struct Memory: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceName: String
        package let profileName: String
        package let memoryId: String
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public func memory(_ memoryId: String) -> Cloudflare.Path.Account.AgentMemory.Namespace.Profile.Memory {
        .init(contract: contract, accountId: accountId, namespaceName: namespaceName, profileName: profileName, memoryId: memoryId)
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile.Memory {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryMemoryGetReply {
        try await self.contract.accounts.agentMemory.namespaces.profiles.memories.get(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            profileName: self.profileName,
            memoryId: self.memoryId
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryMemoryGetReply {
        try await self.contract.accounts.agentMemory.namespaces.profiles.memories.delete(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            profileName: self.profileName,
            memoryId: self.memoryId
        )
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public struct Session: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let namespaceName: String
        package let profileName: String
        package let sessionId: String
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile {
    public func session(_ sessionId: String) -> Cloudflare.Path.Account.AgentMemory.Namespace.Profile.Session {
        .init(contract: contract, accountId: accountId, namespaceName: namespaceName, profileName: profileName, sessionId: sessionId)
    }
}

extension Cloudflare.Path.Account.AgentMemory.Namespace.Profile.Session {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AgentMemoryNamespaceDeleteReply {
        try await self.contract.accounts.agentMemory.namespaces.profiles.sessions.delete(
            accountId: self.accountId,
            namespaceName: self.namespaceName,
            profileName: self.profileName,
            sessionId: self.sessionId
        )
    }
}

extension Cloudflare.Path.Account {
    public struct AiGateway: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var aiGateway: Cloudflare.Path.Account.AiGateway { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway {
    public struct Billing: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway {
    public var billing: Cloudflare.Path.Account.AiGateway.Billing { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public struct CreditBalance: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public var creditBalance: Cloudflare.Path.Account.AiGateway.Billing.CreditBalance { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.CreditBalance {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetCreditBalanceResponse {
        try await self.contract.accounts.aiGateway.billing.creditBalance.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public struct InvoiceHistory: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public var invoiceHistory: Cloudflare.Path.Account.AiGateway.Billing.InvoiceHistory { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.InvoiceHistory {
    public func get(
        type: CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request.GetQuery.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetInvoiceHistoryResponse {
        try await self.contract.accounts.aiGateway.billing.invoiceHistory.get(accountId: self.accountId, CloudflareContracts11.Accounts.AiGateway.Billing.InvoiceHistory.Request.GetQuery(type: type))
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public struct InvoicePreview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AiGateway.Billing {
    public var invoicePreview: Cloudflare.Path.Account.AiGateway.Billing.InvoicePreview { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AiGateway.Billing.InvoicePreview {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AigBillingGetInvoicePreviewResponse {
        try await self.contract.accounts.aiGateway.billing.invoicePreview.get(accountId: self.accountId)
    }
}
