public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_9
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public struct Secrets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public var secrets: Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Secrets {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Secrets {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.List {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.secrets.list(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName)
    }

    public func replace(_ request: Cloudflare.WorkersSecret) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Replace {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.secrets.replace(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName, request)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public struct SecretsBulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public var secretsBulk: Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.SecretsBulk {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.SecretsBulk {
    public func update(
        secrets: [String: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request.Update.Secrets?]? = nil,
        versionTags: JSON? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Reply.Update {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.secretsBulk.update(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.SecretsBulk.Request.Update(secrets: secrets, versionTags: versionTags)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public var settings: Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Settings {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Settings {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Get {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.settings.get(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName)
    }

    public func update(
        settings: Cloudflare.Encoded<Cloudflare.WorkersNamespaceScriptAndVersionSettingsItem>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Reply.Update {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.settings.update(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Settings.Request.Update(settings: settings)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public var tags: Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Tags {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Tags {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.List {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.tags.list(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName)
    }

    public func replace(
        _ request: [String]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.ReplaceAccountIdDispatchNamespaceScriptNameRequest {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.tags.replace(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName, request)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public struct Secret: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
        package let secretName: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public func secret(_ secretName: String) -> Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Secret {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName, secretName: secretName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Secret {
    public func get(urlEncoded: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Reply.Get {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.secrets.get(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            secretName: self.secretName,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Request.GetQuery(urlEncoded: urlEncoded)
        )
    }

    public func delete(urlEncoded: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.secrets.delete(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            secretName: self.secretName,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Secrets.Request.DeleteQuery(urlEncoded: urlEncoded)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public struct Tag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
        package let tag: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public func tag(_ tag: String) -> Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Tag {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName, tag: tag)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Tag {
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.tags.replace(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            tag: self.tag
        )
    }

    public func update(value: String, apiVersion: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersTagsKvResponse {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.tags.update(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            tag: self.tag,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.UpdateHeaders(apiVersion: apiVersion),
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.Update(value: value)
        ).body
    }

    public func delete(apiVersion: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.Delete {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.tags.delete(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            tag: self.tag,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.DeleteHeaders(apiVersion: apiVersion)
        ).body
    }

    public func updateReply(
        value: String,
        apiVersion: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.UpdateHeaders, Cloudflare.WorkersTagsKvResponse> {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.tags.update(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            tag: self.tag,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.UpdateHeaders(apiVersion: apiVersion),
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.Update(value: value)
        )
    }

    public func deleteReply(
        apiVersion: String? = nil
    ) async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.DeleteHeaders,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Reply.Delete
        >
    {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.tags.delete(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            tag: self.tag,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Tags.Request.DeleteHeaders(apiVersion: apiVersion)
        )
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Domains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var domains: Cloudflare.Path.Account.Workers.Domains { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Domains {
    public func list(
        zoneId: String? = nil,
        zoneName: String? = nil,
        service: String? = nil,
        hostname: String? = nil,
        environment: String? = nil,
        previewsEnabled: Bool? = nil,
        enabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Domains.Reply.List {
        try await self.contract.accounts.workers.domains.list(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Domains.Request.ListQuery(
                zoneId: zoneId,
                zoneName: zoneName,
                service: service,
                hostname: hostname,
                environment: environment,
                previewsEnabled: previewsEnabled,
                enabled: enabled
            )
        )
    }

    public func replace(
        certId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        enabled: Bool,
        environment: String,
        hostname: String,
        id: String,
        previewsEnabled: Bool,
        service: String,
        zoneId: String,
        zoneName: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Domains.Reply.Replace {
        try await self.contract.accounts.workers.domains.replace(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Domains.Request.Replace(
                certId: certId,
                enabled: enabled,
                environment: environment,
                hostname: hostname,
                id: id,
                previewsEnabled: previewsEnabled,
                service: service,
                zoneId: zoneId,
                zoneName: zoneName
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct DurableObjects: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var durableObjects: Cloudflare.Path.Account.Workers.DurableObjects { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.DurableObjects {
    public struct Namespaces: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects {
    public var namespaces: Cloudflare.Path.Account.Workers.DurableObjects.Namespaces { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespaces {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Reply.List {
        try await self.contract.accounts.workers.durableObjects.namespaces.list(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects {
    public struct Namespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects {
    public func namespace(_ id: String) -> Cloudflare.Path.Account.Workers.DurableObjects.Namespace { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace {
    public var export: Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Export { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Export {
    public func get(
        durableObjectId: String? = nil,
        durableObjectName: String? = nil,
        jurisdiction: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request.GetQuery.Jurisdiction? = nil,
        bookmark: String? = nil,
        timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.workers.durableObjects.namespaces.export.get(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Export.Request.GetQuery(
                durableObjectId: durableObjectId,
                durableObjectName: durableObjectName,
                jurisdiction: jurisdiction,
                bookmark: bookmark,
                timestamp: timestamp
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace {
    public struct Objects: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace {
    public var objects: Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Objects { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Objects {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Reply.List {
        try await self.contract.accounts.workers.durableObjects.namespaces.objects.list(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Objects.Request.ListQuery(limit: limit, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace {
    public var query: Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Query { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Query {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Query {
    public var v2: Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Query.V2 { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Workers.DurableObjects.Namespace.Query.V2 {
    public func create(
        _ request: CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Request.CreateBody
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.DurableObjects.Namespaces.Query.V2.Reply.Create {
        try await self.contract.accounts.workers.durableObjects.namespaces.query.v2.create(accountId: self.accountId, id: self.id, request)
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Observability: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var observability: Cloudflare.Path.Account.Workers.Observability { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Destinations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public var destinations: Cloudflare.Path.Account.Workers.Observability.Destinations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Destinations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.Order? = nil,
        orderBy: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery.OrderBy? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.List {
        try await self.contract.accounts.workers.observability.destinations.list(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.ListQuery(page: page, perPage: perPage, order: order, orderBy: orderBy)
        )
    }

    public func create(
        configuration: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create.Configuration,
        enabled: Bool,
        name: String,
        skipPreflightCheck: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Create {
        try await self.contract.accounts.workers.observability.destinations.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Create(configuration: configuration, enabled: enabled, name: name, skipPreflightCheck: skipPreflightCheck)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Destinations {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let slug: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Destinations {
    public func callAsFunction(_ slug: String) -> Cloudflare.Path.Account.Workers.Observability.Destinations.Item { .init(contract: contract, accountId: accountId, slug: slug) }
}

extension Cloudflare.Path.Account.Workers.Observability.Destinations.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.DestinationGetReply {
        try await self.contract.accounts.workers.observability.destinations.get(accountId: self.accountId, slug: self.slug)
    }

    public func update(
        enabled: Bool,
        configuration: CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update.Configuration? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.DestinationGetReply {
        try await self.contract.accounts.workers.observability.destinations.update(
            accountId: self.accountId,
            slug: self.slug,
            CloudflareContracts9.Accounts.Workers.Observability.Destinations.Request.Update(enabled: enabled, configuration: configuration)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Destinations.Reply.Delete {
        try await self.contract.accounts.workers.observability.destinations.delete(accountId: self.accountId, slug: self.slug)
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public struct Issues: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability {
    public var issues: Cloudflare.Path.Account.Workers.Observability.Issues { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.Order? = nil,
        orderBy: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.OrderBy? = nil,
        search: String? = nil,
        service: String? = nil,
        type: String? = nil,
        status: CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Reply.List {
        try await self.contract.accounts.workers.observability.issues.list(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Request.ListQuery(
                page: page,
                perPage: perPage,
                order: order,
                orderBy: orderBy,
                search: search,
                service: service,
                type: type,
                status: status
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public struct Automations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues {
    public var automations: Cloudflare.Path.Account.Workers.Observability.Issues.Automations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Observability.Issues.Automations {
    public func get(service: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Reply.GetAccountIdQuery {
        try await self.contract.accounts.workers.observability.issues.automations.get(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.GetAccountIdQuery(service: service)
        )
    }

    public func create(
        policyId: String,
        afterInactivitySeconds: Int64? = nil,
        afterOccurrences: Int64? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        service: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IssuesAutomationsCreateReply {
        try await self.contract.accounts.workers.observability.issues.automations.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Observability.Issues.Automations.Request.Create(
                policyId: policyId,
                afterInactivitySeconds: afterInactivitySeconds,
                afterOccurrences: afterOccurrences,
                enabled: enabled,
                name: name,
                service: service
            )
        )
    }
}
