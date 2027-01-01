public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_26
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_14
public import Form
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_4648
public import JSON

extension Cloudflare.Path.Account.RegistrarSandbox {
    public struct Extension: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let `extension`: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public func `extension`(_ `extension`: String) -> Cloudflare.Path.Account.RegistrarSandbox.Extension { .init(contract: contract, accountId: accountId, extension: `extension`) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Extension {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxExtensionResponseSingle {
        try await self.contract.accounts.registrarSandbox.extensions.get(accountId: self.accountId, extension: self.`extension`).body
    }

    public func getReply() async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.GetHeaders, Cloudflare.RegistrarSandboxExtensionResponseSingle>
    {
        try await self.contract.accounts.registrarSandbox.extensions.get(accountId: self.accountId, extension: self.`extension`)
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public func domain(_ domainName: String) -> Cloudflare.Path.Account.RegistrarSandbox.Domain { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.get(accountId: self.accountId, domainName: self.domainName)
    }

    public func update(autoRenew: Bool? = nil, prefer: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.update(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.UpdateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Update(autoRenew: autoRenew)
        ).body
    }

    public func updateReply(
        autoRenew: Bool? = nil,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.UpdateHeaders, Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle>
    {
        try await self.contract.accounts.registrarSandbox.registrations.update(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.UpdateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Update(autoRenew: autoRenew)
        )
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain {
    public struct Contacts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain {
    public var contacts: Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationContactsResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.contacts.get(accountId: self.accountId, domainName: self.domainName)
    }

    public func update(
        contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update.Contacts,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.contacts.update(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.UpdateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update(contacts: contacts)
        ).body
    }

    public func updateReply(
        contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update.Contacts,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Reply.UpdateHeaders, Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle>
    {
        try await self.contract.accounts.registrarSandbox.registrations.contacts.update(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.UpdateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update(contacts: contacts)
        )
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts {
    public struct UpdateCancel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts {
    public var updateCancel: Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts.UpdateCancel { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts.UpdateCancel {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.contacts.updateCancel.create(accountId: self.accountId, domainName: self.domainName).body
    }

    public func createReply() async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders,
            Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle
        >
    {
        try await self.contract.accounts.registrarSandbox.registrations.contacts.updateCancel.create(accountId: self.accountId, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts {
    public struct UpdateStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts {
    public var updateStatus: Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts.UpdateStatus { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.Contacts.UpdateStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.contacts.updateStatus.get(accountId: self.accountId, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain {
    public struct RegistrationStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain {
    public var registrationStatus: Cloudflare.Path.Account.RegistrarSandbox.Domain.RegistrationStatus { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.RegistrationStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.registrationStatus.get(accountId: self.accountId, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain {
    public struct UpdateStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain {
    public var updateStatus: Cloudflare.Path.Account.RegistrarSandbox.Domain.UpdateStatus { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Domain.UpdateStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.updateStatus.get(accountId: self.accountId, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account {
    public struct Registrar: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var registrar: Cloudflare.Path.Account.Registrar { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Registrar {
    public struct DomainCheck: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Registrar {
    public var domainCheck: Cloudflare.Path.Account.Registrar.DomainCheck { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Registrar.DomainCheck {
    public func create(domains: [String]) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarDomainCheckResponse {
        try await self.contract.accounts.registrar.domainCheck.create(accountId: self.accountId, CloudflareContracts26.Accounts.Registrar.DomainCheck.Request.Create(domains: domains))
    }
}

extension Cloudflare.Path.Account.Registrar {
    public struct DomainSearch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Registrar {
    public var domainSearch: Cloudflare.Path.Account.Registrar.DomainSearch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Registrar.DomainSearch {
    public func get(q: String, extensions: Cloudflare.Joined<String>? = nil, limit: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarDomainSearchResponse {
        try await self.contract.accounts.registrar.domainSearch.get(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.Registrar.DomainSearch.Request.GetQuery(q: q, extensions: extensions, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.Registrar {
    public struct DomainTransferCheck: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Registrar {
    public var domainTransferCheck: Cloudflare.Path.Account.Registrar.DomainTransferCheck { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Registrar.DomainTransferCheck {
    public func create(
        domains: [CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Request.Create.Domains]
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarDomainTransferCheckResponse {
        try await self.contract.accounts.registrar.domainTransferCheck.create(accountId: self.accountId, CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Request.Create(domains: domains))
    }
}

extension Cloudflare.Path.Account.Registrar {
    public struct Extensions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Registrar {
    public var extensions: Cloudflare.Path.Account.Registrar.Extensions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Registrar.Extensions {
    public func list(
        name: String? = nil,
        cursor: String? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.Direction? = nil,
        sortBy: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.SortBy? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarExtensionResponseCollection {
        try await self.contract.accounts.registrar.extensions.list(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery(name: name, cursor: cursor, perPage: perPage, direction: direction, sortBy: sortBy)
        ).body
    }

    public func listReply(
        name: String? = nil,
        cursor: String? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.Direction? = nil,
        sortBy: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.SortBy? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Extensions.Reply.ListHeaders, Cloudflare.RegistrarExtensionResponseCollection> {
        try await self.contract.accounts.registrar.extensions.list(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery(name: name, cursor: cursor, perPage: perPage, direction: direction, sortBy: sortBy)
        )
    }
}

extension Cloudflare.Path.Account.Registrar {
    public struct Registrations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Registrar {
    public var registrations: Cloudflare.Path.Account.Registrar.Registrations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Registrar.Registrations {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.Direction? = nil,
        sortBy: CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.SortBy? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationResponseCollection {
        try await self.contract.accounts.registrar.registrations.list(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery(cursor: cursor, perPage: perPage, direction: direction, sortBy: sortBy)
        )
    }

    public func create(
        domainName: String,
        acknowledgements: JSON? = nil,
        autoRenew: Bool? = nil,
        contactExtensions: JSON? = nil,
        contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.Contacts? = nil,
        privacyMode: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.PrivacyMode? = nil,
        years: Int64? = nil,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.create(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.CreateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create(
                domainName: domainName,
                acknowledgements: acknowledgements,
                autoRenew: autoRenew,
                contactExtensions: contactExtensions,
                contacts: contacts,
                privacyMode: privacyMode,
                years: years
            )
        ).body
    }

    public func createReply(
        domainName: String,
        acknowledgements: JSON? = nil,
        autoRenew: Bool? = nil,
        contactExtensions: JSON? = nil,
        contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.Contacts? = nil,
        privacyMode: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.PrivacyMode? = nil,
        years: Int64? = nil,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Reply.CreateHeaders, Cloudflare.RegistrarWorkflowStatusResponseSingle> {
        try await self.contract.accounts.registrar.registrations.create(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.CreateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create(
                domainName: domainName,
                acknowledgements: acknowledgements,
                autoRenew: autoRenew,
                contactExtensions: contactExtensions,
                contacts: contacts,
                privacyMode: privacyMode,
                years: years
            )
        )
    }
}

extension Cloudflare.Path.Account.Registrar {
    public struct Extension: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let `extension`: String
    }
}

extension Cloudflare.Path.Account.Registrar {
    public func `extension`(_ `extension`: String) -> Cloudflare.Path.Account.Registrar.Extension { .init(contract: contract, accountId: accountId, extension: `extension`) }
}

extension Cloudflare.Path.Account.Registrar.Extension {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarExtensionResponseSingle {
        try await self.contract.accounts.registrar.extensions.get(accountId: self.accountId, extension: self.`extension`).body
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Extensions.Reply.GetHeaders, Cloudflare.RegistrarExtensionResponseSingle> {
        try await self.contract.accounts.registrar.extensions.get(accountId: self.accountId, extension: self.`extension`)
    }
}

extension Cloudflare.Path.Account.Registrar {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.Registrar {
    public func domain(_ domainName: String) -> Cloudflare.Path.Account.Registrar.Domain { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationResponseSingle {
        try await self.contract.accounts.registrar.registrations.get(accountId: self.accountId, domainName: self.domainName)
    }

    public func update(autoRenew: Bool? = nil, prefer: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.update(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.UpdateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.Update(autoRenew: autoRenew)
        ).body
    }

    public func transferIn(
        authCode: IETF.RFC.`4648`.Base64.Bytes? = nil,
        autoRenew: Bool? = nil,
        contactExtensions: JSON? = nil,
        contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.Contacts? = nil,
        privacyMode: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.PrivacyMode? = nil,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.transferIn(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferInHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn(
                authCode: authCode,
                autoRenew: autoRenew,
                contactExtensions: contactExtensions,
                contacts: contacts,
                privacyMode: privacyMode
            )
        ).body
    }

    public func updateReply(
        autoRenew: Bool? = nil,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Reply.UpdateHeaders, Cloudflare.RegistrarWorkflowStatusResponseSingle> {
        try await self.contract.accounts.registrar.registrations.update(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.UpdateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.Update(autoRenew: autoRenew)
        )
    }

    public func transferInReply(
        authCode: IETF.RFC.`4648`.Base64.Bytes? = nil,
        autoRenew: Bool? = nil,
        contactExtensions: JSON? = nil,
        contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.Contacts? = nil,
        privacyMode: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.PrivacyMode? = nil,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Reply.TransferInHeaders, Cloudflare.RegistrarWorkflowStatusResponseSingle> {
        try await self.contract.accounts.registrar.registrations.transferIn(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferInHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn(
                authCode: authCode,
                autoRenew: autoRenew,
                contactExtensions: contactExtensions,
                contacts: contacts,
                privacyMode: privacyMode
            )
        )
    }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public struct Contacts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public var contacts: Cloudflare.Path.Account.Registrar.Domain.Contacts { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.Registrar.Domain.Contacts {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationContactsResponseSingle {
        try await self.contract.accounts.registrar.registrations.contacts.get(accountId: self.accountId, domainName: self.domainName)
    }

    public func update(
        contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update.Contacts,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.contacts.update(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.UpdateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update(contacts: contacts)
        ).body
    }

    public func updateReply(
        contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update.Contacts,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Reply.UpdateHeaders, Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle>
    {
        try await self.contract.accounts.registrar.registrations.contacts.update(
            accountId: self.accountId,
            domainName: self.domainName,
            CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.UpdateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update(contacts: contacts)
        )
    }
}

extension Cloudflare.Path.Account.Registrar.Domain.Contacts {
    public struct UpdateCancel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.Registrar.Domain.Contacts {
    public var updateCancel: Cloudflare.Path.Account.Registrar.Domain.Contacts.UpdateCancel { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.Registrar.Domain.Contacts.UpdateCancel {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.contacts.updateCancel.create(accountId: self.accountId, domainName: self.domainName).body
    }

    public func createReply() async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders, Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle>
    {
        try await self.contract.accounts.registrar.registrations.contacts.updateCancel.create(accountId: self.accountId, domainName: self.domainName)
    }
}
