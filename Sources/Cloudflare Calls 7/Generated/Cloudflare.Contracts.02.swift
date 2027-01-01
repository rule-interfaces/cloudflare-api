public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_6
public import Cloudflare_Contracts_26
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_8
public import Cloudflare_Contracts_9
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_8
public import Coder
public import Form
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Recording: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let recordingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public func recording(_ recordingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Realtime.Kit.Item.Recording {
        .init(contract: contract, accountId: accountId, appId: appId, recordingId: recordingId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Recording {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Get {
        try await self.contract.accounts.realtime.kit.recordings.get(accountId: self.accountId, appId: self.appId, recordingId: self.recordingId)
    }

    public func replace(
        action: CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Replace.Action
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Reply.Replace {
        try await self.contract.accounts.realtime.kit.recordings.replace(
            accountId: self.accountId,
            appId: self.appId,
            recordingId: self.recordingId,
            CloudflareContracts8.Accounts.Realtime.Kit.Recordings.Request.Replace(action: action)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Session: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public func session(_ sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Realtime.Kit.Item.Session {
        .init(contract: contract, accountId: accountId, appId: appId, sessionId: sessionId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public func get(includeBreakoutRooms: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Reply.GetAccountIdAppIdSessionId {
        try await self.contract.accounts.realtime.kit.sessions.get(
            accountId: self.accountId,
            appId: self.appId,
            sessionId: self.sessionId,
            CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Request.GetAccountIdAppIdSessionIdQuery(includeBreakoutRooms: includeBreakoutRooms)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public struct Chat: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public var chat: Cloudflare.Path.Account.Realtime.Kit.Item.Session.Chat { .init(contract: contract, accountId: accountId, appId: appId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session.Chat {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Chat.Reply.Get {
        try await self.contract.accounts.realtime.kit.sessions.chat.get(accountId: self.accountId, appId: self.appId, sessionId: self.sessionId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public struct LivestreamSessions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public var livestreamSessions: Cloudflare.Path.Account.Realtime.Kit.Item.Session.LivestreamSessions { .init(contract: contract, accountId: accountId, appId: appId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session.LivestreamSessions {
    public func get(perPage: Int64? = nil, pageNo: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Reply.Get {
        try await self.contract.accounts.realtime.kit.sessions.livestreamSessions.get(
            accountId: self.accountId,
            appId: self.appId,
            sessionId: self.sessionId,
            CloudflareContracts8.Accounts.Realtime.Kit.Sessions.LivestreamSessions.Request.GetQuery(perPage: perPage, pageNo: pageNo)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public struct Participants: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public var participants: Cloudflare.Path.Account.Realtime.Kit.Item.Session.Participants { .init(contract: contract, accountId: accountId, appId: appId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session.Participants {
    public func get(
        search: String? = nil,
        pageNo: Int64? = nil,
        perPage: Int64? = nil,
        sortOrder: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.SortOrder? = nil,
        sortBy: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.SortBy? = nil,
        includePeerEvents: Bool? = nil,
        view: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery.View? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdQuery {
        try await self.contract.accounts.realtime.kit.sessions.participants.get(
            accountId: self.accountId,
            appId: self.appId,
            sessionId: self.sessionId,
            CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdQuery(
                search: search,
                pageNo: pageNo,
                perPage: perPage,
                sortOrder: sortOrder,
                sortBy: sortBy,
                includePeerEvents: includePeerEvents,
                view: view
            )
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public var summary: Cloudflare.Path.Account.Realtime.Kit.Item.Session.Summary { .init(contract: contract, accountId: accountId, appId: appId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session.Summary {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Get {
        try await self.contract.accounts.realtime.kit.sessions.summary.get(accountId: self.accountId, appId: self.appId, sessionId: self.sessionId)
    }

    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Summary.Reply.Create {
        try await self.contract.accounts.realtime.kit.sessions.summary.create(accountId: self.accountId, appId: self.appId, sessionId: self.sessionId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public struct Transcript: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public var transcript: Cloudflare.Path.Account.Realtime.Kit.Item.Session.Transcript { .init(contract: contract, accountId: accountId, appId: appId, sessionId: sessionId) }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session.Transcript {
    public func get(
        format: CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request.GetQuery.Format? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Reply.Get {
        try await self.contract.accounts.realtime.kit.sessions.transcript.get(
            accountId: self.accountId,
            appId: self.appId,
            sessionId: self.sessionId,
            CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Transcript.Request.GetQuery(format: format)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public struct Participant: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let participantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session {
    public func participant(_ participantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Realtime.Kit.Item.Session.Participant {
        .init(contract: contract, accountId: accountId, appId: appId, sessionId: sessionId, participantId: participantId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Session.Participant {
    public func get(includePeerEvents: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Reply.GetAccountIdAppIdSessionIdParticipantId {
        try await self.contract.accounts.realtime.kit.sessions.participants.get(
            accountId: self.accountId,
            appId: self.appId,
            sessionId: self.sessionId,
            participantId: self.participantId,
            CloudflareContracts8.Accounts.Realtime.Kit.Sessions.Participants.Request.GetAccountIdAppIdSessionIdParticipantIdQuery(includePeerEvents: includePeerEvents)
        )
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public struct Webhook: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item {
    public func webhook(_ webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Realtime.Kit.Item.Webhook {
        .init(contract: contract, accountId: accountId, appId: appId, webhookId: webhookId)
    }
}

extension Cloudflare.Path.Account.Realtime.Kit.Item.Webhook {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse {
        try await self.contract.accounts.realtime.kit.webhooks.get(accountId: self.accountId, appId: self.appId, webhookId: self.webhookId)
    }

    public func replace(
        events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Replace.Events],
        name: String,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        enabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse {
        try await self.contract.accounts.realtime.kit.webhooks.replace(
            accountId: self.accountId,
            appId: self.appId,
            webhookId: self.webhookId,
            CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Replace(events: events, name: name, url: url, enabled: enabled)
        )
    }

    public func update(
        enabled: Bool? = nil,
        events: [CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Update.Events]? = nil,
        name: String? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse {
        try await self.contract.accounts.realtime.kit.webhooks.update(
            accountId: self.accountId,
            appId: self.appId,
            webhookId: self.webhookId,
            CloudflareContracts8.Accounts.Realtime.Kit.Webhooks.Request.Update(enabled: enabled, events: events, name: name, url: url)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.RealtimekitWebhookSuccessResponse {
        try await self.contract.accounts.realtime.kit.webhooks.delete(accountId: self.accountId, appId: self.appId, webhookId: self.webhookId)
    }
}

extension Cloudflare.Path.Account.Realtime {
    public struct SfuApps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Realtime {
    public var sfuApps: Cloudflare.Path.Account.Realtime.SfuApps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Realtime.SfuApps {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseCollection { try await self.contract.accounts.realtime.sfuApps.list(accountId: self.accountId) }

    public func create(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingleWithSecret {
        try await self.contract.accounts.realtime.sfuApps.create(accountId: self.accountId, CloudflareContracts9.Accounts.Realtime.SfuApps.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Realtime.SfuApps {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.SfuApps {
    public func callAsFunction(_ appId: String) -> Cloudflare.Path.Account.Realtime.SfuApps.Item { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.SfuApps.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle { try await self.contract.accounts.realtime.sfuApps.get(accountId: self.accountId, appId: self.appId) }

    public func replace(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle {
        try await self.contract.accounts.realtime.sfuApps.replace(accountId: self.accountId, appId: self.appId, CloudflareContracts9.Accounts.Realtime.SfuApps.Request.Replace(name: name))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle {
        try await self.contract.accounts.realtime.sfuApps.delete(accountId: self.accountId, appId: self.appId)
    }
}

extension Cloudflare.Path.Account.Realtime.SfuApps.Item {
    public struct Secrets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.SfuApps.Item {
    public var secrets: Cloudflare.Path.Account.Realtime.SfuApps.Item.Secrets { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.SfuApps.Item.Secrets {
    public struct Rotate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Realtime.SfuApps.Item.Secrets {
    public var rotate: Cloudflare.Path.Account.Realtime.SfuApps.Item.Secrets.Rotate { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Realtime.SfuApps.Item.Secrets.Rotate {
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.CallsAppSecretRotationResponse {
        try await self.contract.accounts.realtime.sfuApps.secrets.rotate.create(accountId: self.accountId, appId: self.appId).body
    }

    public func createReply() async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts9.Accounts.Realtime.SfuApps.Secrets.Rotate.Reply.CreateHeaders, Cloudflare.CallsAppSecretRotationResponse>
    {
        try await self.contract.accounts.realtime.sfuApps.secrets.rotate.create(accountId: self.accountId, appId: self.appId)
    }
}

extension Cloudflare.Path.Account.Realtime {
    public struct TurnKeys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Realtime {
    public var turnKeys: Cloudflare.Path.Account.Realtime.TurnKeys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Realtime.TurnKeys {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyCollection { try await self.contract.accounts.realtime.turnKeys.list(accountId: self.accountId) }

    public func create(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeySingleWithSecret {
        try await self.contract.accounts.realtime.turnKeys.create(accountId: self.accountId, CloudflareContracts9.Accounts.Realtime.TurnKeys.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Realtime {
    public struct Key: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let keyId: String
    }
}

extension Cloudflare.Path.Account.Realtime {
    public func key(_ keyId: String) -> Cloudflare.Path.Account.Realtime.Key { .init(contract: contract, accountId: accountId, keyId: keyId) }
}

extension Cloudflare.Path.Account.Realtime.Key {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle {
        try await self.contract.accounts.realtime.turnKeys.get(accountId: self.accountId, keyId: self.keyId)
    }

    public func replace(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle {
        try await self.contract.accounts.realtime.turnKeys.replace(accountId: self.accountId, keyId: self.keyId, CloudflareContracts9.Accounts.Realtime.TurnKeys.Request.Replace(name: name))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle {
        try await self.contract.accounts.realtime.turnKeys.delete(accountId: self.accountId, keyId: self.keyId)
    }
}

extension Cloudflare.Path.Account {
    public struct Receipts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var receipts: Cloudflare.Path.Account.Receipts { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account {
    public struct RegistrarSandbox: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var registrarSandbox: Cloudflare.Path.Account.RegistrarSandbox { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public struct DomainCheck: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public var domainCheck: Cloudflare.Path.Account.RegistrarSandbox.DomainCheck { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.DomainCheck {
    public func create(domains: [String]) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxDomainCheckResponse {
        try await self.contract.accounts.registrarSandbox.domainCheck.create(accountId: self.accountId, CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck.Request.Create(domains: domains))
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public struct DomainSearch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public var domainSearch: Cloudflare.Path.Account.RegistrarSandbox.DomainSearch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.DomainSearch {
    public func get(q: String, extensions: Cloudflare.Joined<String>? = nil, limit: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxDomainSearchResponse {
        try await self.contract.accounts.registrarSandbox.domainSearch.get(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch.Request.GetQuery(q: q, extensions: extensions, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public struct Extensions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public var extensions: Cloudflare.Path.Account.RegistrarSandbox.Extensions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Extensions {
    public func list(
        name: String? = nil,
        cursor: String? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.Direction? = nil,
        sortBy: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.SortBy? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxExtensionResponseCollection {
        try await self.contract.accounts.registrarSandbox.extensions.list(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery(name: name, cursor: cursor, perPage: perPage, direction: direction, sortBy: sortBy)
        ).body
    }

    public func listReply(
        name: String? = nil,
        cursor: String? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.Direction? = nil,
        sortBy: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.SortBy? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.ListHeaders, Cloudflare.RegistrarSandboxExtensionResponseCollection> {
        try await self.contract.accounts.registrarSandbox.extensions.list(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery(name: name, cursor: cursor, perPage: perPage, direction: direction, sortBy: sortBy)
        )
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public struct Registrations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.RegistrarSandbox {
    public var registrations: Cloudflare.Path.Account.RegistrarSandbox.Registrations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.RegistrarSandbox.Registrations {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.Direction? = nil,
        sortBy: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.SortBy? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationResponseCollection {
        try await self.contract.accounts.registrarSandbox.registrations.list(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery(cursor: cursor, perPage: perPage, direction: direction, sortBy: sortBy)
        )
    }

    public func create(
        domainName: String,
        acknowledgements: JSON? = nil,
        autoRenew: Bool? = nil,
        contactExtensions: JSON? = nil,
        contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.Contacts? = nil,
        privacyMode: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.PrivacyMode? = nil,
        years: Int64? = nil,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrarSandbox.registrations.create(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.CreateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create(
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
        contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.Contacts? = nil,
        privacyMode: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.PrivacyMode? = nil,
        years: Int64? = nil,
        prefer: String? = nil
    ) async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.CreateHeaders, Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle>
    {
        try await self.contract.accounts.registrarSandbox.registrations.create(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.CreateHeaders(prefer: prefer),
            CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create(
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
