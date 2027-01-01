public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_10
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_9
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import Email
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Workers {
    public struct Placement: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var placement: Cloudflare.Path.Account.Workers.Placement { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Placement {
    public struct Regions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Placement {
    public var regions: Cloudflare.Path.Account.Workers.Placement.Regions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Placement.Regions {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Placement.Regions.Reply.Get {
        try await self.contract.accounts.workers.placement.regions.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Scripts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var scripts: Cloudflare.Path.Account.Workers.Scripts { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Scripts {
    public func list(tags: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptResponseCollection {
        try await self.contract.accounts.workers.scripts.list(accountId: self.accountId, CloudflareContracts10.Accounts.Workers.Scripts.Request.ListQuery(tags: tags))
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct ScriptsSearch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var scriptsSearch: Cloudflare.Path.Account.Workers.ScriptsSearch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.ScriptsSearch {
    public func list(
        name: String? = nil,
        id: String? = nil,
        orderBy: CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request.ListQuery.OrderBy? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List {
        try await self.contract.accounts.workers.scriptsSearch.list(
            accountId: self.accountId,
            CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request.ListQuery(name: name, id: id, orderBy: orderBy, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Services: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var services: Cloudflare.Path.Account.Workers.Services { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers {
    public struct Subdomain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var subdomain: Cloudflare.Path.Account.Workers.Subdomain { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Subdomain {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Get {
        try await self.contract.accounts.workers.subdomain.get(accountId: self.accountId)
    }

    public func replace(subdomain: String) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Subdomain.Reply.Replace {
        try await self.contract.accounts.workers.subdomain.replace(accountId: self.accountId, CloudflareContracts10.Accounts.Workers.Subdomain.Request.Replace(subdomain: subdomain))
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.workers.subdomain.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Workers {
    public struct Workers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var workers: Cloudflare.Path.Account.Workers.Workers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Workers {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        orderBy: CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.OrderBy? = nil,
        order: CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.List {
        try await self.contract.accounts.workers.workers.list(
            accountId: self.accountId,
            CloudflareContracts10.Accounts.Workers.Workers.Request.ListQuery(page: page, perPage: perPage, orderBy: orderBy, order: order)
        )
    }

    public func create(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: String,
        logpush: Bool,
        name: String,
        observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.Observability,
        references: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.References,
        subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.Subdomain,
        tags: [String],
        tailConsumers: [Cloudflare.QueueProducers],
        updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Create.PreviewsBaseConfig? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.Create {
        try await self.contract.accounts.workers.workers.create(
            accountId: self.accountId,
            CloudflareContracts10.Accounts.Workers.Workers.Request.Create(
                createdOn: createdOn,
                id: id,
                logpush: logpush,
                name: name,
                observability: observability,
                references: references,
                subdomain: subdomain,
                tags: tags,
                tailConsumers: tailConsumers,
                updatedOn: updatedOn,
                deployedOn: deployedOn,
                previewsBaseConfig: previewsBaseConfig
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public func domain(_ domainId: String) -> Cloudflare.Path.Account.Workers.Domain { .init(contract: contract, accountId: accountId, domainId: domainId) }
}

extension Cloudflare.Path.Account.Workers.Domain {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Domains.Reply.Get {
        try await self.contract.accounts.workers.domains.get(accountId: self.accountId, domainId: self.domainId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon {
        try await self.contract.accounts.workers.domains.delete(accountId: self.accountId, domainId: self.domainId)
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Script: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public func script(_ scriptName: String) -> Cloudflare.Path.Account.Workers.Script { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script {
    public func get() async throws(Cloudflare.Failure) -> [Byte]? { try await self.contract.accounts.workers.scripts.get(accountId: self.accountId, scriptName: self.scriptName).body }

    public func replace(
        metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace.Values.Metadata>,
        bindingsInherit: String? = nil,
        filesValue: [HTTP.Body.Multipart.File] = []
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Reply.Replace {
        try await self.contract.accounts.workers.scripts.replace(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceQuery(bindingsInherit: bindingsInherit),
            CloudflareContracts10.Accounts.Workers.Scripts.Request.Replace(metadata: metadata, filesValue: filesValue)
        )
    }

    public func delete(force: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult {
        try await self.contract.accounts.workers.scripts.delete(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Request.DeleteQuery(force: force)
        )
    }

    public func assetsUploadSession(manifest: [String: Cloudflare.WorkersManifestValue]) async throws(Cloudflare.Failure) -> Cloudflare.WorkersCreateAssetsUploadSessionResponse {
        try await self.contract.accounts.workers.scripts.assetsUploadSession(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Request.AssetsUploadSession(manifest: manifest)
        )
    }

    public func replaceJavascript(
        _ query: CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceJavascriptQuery,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascript {
        try await self.contract.accounts.workers.scripts.replaceJavascript(accountId: self.accountId, scriptName: self.scriptName, query, request)
    }

    public func replaceJavascriptScriptName(
        _ query: CloudflareContracts10.Accounts.Workers.Scripts.Request.ReplaceJavascriptScriptNameQuery,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Reply.ReplaceJavascriptScriptName {
        try await self.contract.accounts.workers.scripts.replaceJavascriptScriptName(accountId: self.accountId, scriptName: self.scriptName, query, request)
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]?> {
        try await self.contract.accounts.workers.scripts.get(accountId: self.accountId, scriptName: self.scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Content: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var content: Cloudflare.Path.Account.Workers.Script.Content { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Content {
    public func replace(
        metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace.Values.Metadata>,
        filesValue: [HTTP.Body.Multipart.File] = [],
        cfWorkerBodyPart: String? = nil,
        cfWorkerMainModulePart: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptResponseSingle {
        try await self.contract.accounts.workers.scripts.content.replace(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.ReplaceHeaders(cfWorkerBodyPart: cfWorkerBodyPart, cfWorkerMainModulePart: cfWorkerMainModulePart),
            CloudflareContracts10.Accounts.Workers.Scripts.Content.Request.Replace(metadata: metadata, filesValue: filesValue)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Script.Content {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script.Content {
    public var v2: Cloudflare.Path.Account.Workers.Script.Content.V2 { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Content.V2 {
    public func get() async throws(Cloudflare.Failure) -> [Byte]? { try await self.contract.accounts.workers.scripts.content.v2.get(accountId: self.accountId, scriptName: self.scriptName).body }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]?> {
        try await self.contract.accounts.workers.scripts.content.v2.get(accountId: self.accountId, scriptName: self.scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Deployments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var deployments: Cloudflare.Path.Account.Workers.Script.Deployments { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Deployments {
    public func get(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery {
        try await self.contract.accounts.workers.scripts.deployments.get(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.GetAccountIdScriptNameQuery(since: since, until: until, page: page, perPage: perPage)
        )
    }

    public func create(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        source: String,
        versions: [CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Versions],
        force: Bool? = nil,
        annotations: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Annotations? = nil,
        authorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        codeUpdateStrategy: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.CodeUpdateStrategy? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.Create {
        try await self.contract.accounts.workers.scripts.deployments.create(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.CreateQuery(force: force),
            CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create(
                createdOn: createdOn,
                id: id,
                source: source,
                versions: versions,
                annotations: annotations,
                authorEmail: authorEmail,
                codeUpdateStrategy: codeUpdateStrategy
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Schedules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var schedules: Cloudflare.Path.Account.Workers.Script.Schedules { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Schedules {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Get {
        try await self.contract.accounts.workers.scripts.schedules.get(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func replace(_ request: [Cloudflare.WorkersSchedule]) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Schedules.Reply.Replace {
        try await self.contract.accounts.workers.scripts.schedules.replace(accountId: self.accountId, scriptName: self.scriptName, request)
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct ScriptSettings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var scriptSettings: Cloudflare.Path.Account.Workers.Script.ScriptSettings { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.ScriptSettings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptSettingsResponse {
        try await self.contract.accounts.workers.scripts.scriptSettings.get(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func update(
        logpush: Bool? = nil,
        observability: CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update.Observability? = nil,
        tags: [String]? = nil,
        tailConsumers: [Cloudflare.WorkersTailConsumersScript]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptSettingsResponse {
        try await self.contract.accounts.workers.scripts.scriptSettings.update(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.ScriptSettings.Request.Update(logpush: logpush, observability: observability, tags: tags, tailConsumers: tailConsumers)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Secrets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var secrets: Cloudflare.Path.Account.Workers.Script.Secrets { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Secrets {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.List {
        try await self.contract.accounts.workers.scripts.secrets.list(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func replace(_ request: Cloudflare.WorkersSecret) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Replace {
        try await self.contract.accounts.workers.scripts.secrets.replace(accountId: self.accountId, scriptName: self.scriptName, request)
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct SecretsBulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var secretsBulk: Cloudflare.Path.Account.Workers.Script.SecretsBulk { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.SecretsBulk {
    public func update(
        secrets: [String: CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request.Update.Secrets?]? = nil,
        versionTags: JSON? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Reply.Update {
        try await self.contract.accounts.workers.scripts.secretsBulk.update(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.SecretsBulk.Request.Update(secrets: secrets, versionTags: versionTags)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var settings: Cloudflare.Path.Account.Workers.Script.Settings { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptAndVersionSettingsResponse {
        try await self.contract.accounts.workers.scripts.settings.get(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func update(settings: Cloudflare.Encoded<Cloudflare.WorkersScriptAndVersionSettingsItem>? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptAndVersionSettingsResponse {
        try await self.contract.accounts.workers.scripts.settings.update(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Settings.Request.Update(settings: settings)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Subdomain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var subdomain: Cloudflare.Path.Account.Workers.Script.Subdomain { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Subdomain {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Get {
        try await self.contract.accounts.workers.scripts.subdomain.get(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func create(enabled: Bool, previewsEnabled: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Create {
        try await self.contract.accounts.workers.scripts.subdomain.create(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Request.Create(enabled: enabled, previewsEnabled: previewsEnabled)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Subdomain.Reply.Delete {
        try await self.contract.accounts.workers.scripts.subdomain.delete(accountId: self.accountId, scriptName: self.scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Tails: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var tails: Cloudflare.Path.Account.Workers.Script.Tails { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Tails {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Get {
        try await self.contract.accounts.workers.scripts.tails.get(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func create() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Tails.Reply.Create {
        try await self.contract.accounts.workers.scripts.tails.create(accountId: self.accountId, scriptName: self.scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct UsageModel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var usageModel: Cloudflare.Path.Account.Workers.Script.UsageModel { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.UsageModel {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorkersUsageModelResponse {
        try await self.contract.accounts.workers.scripts.usageModel.get(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func replace(
        usageModel: CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request.Replace.UsageModel? = nil,
        userLimits: Cloudflare.WorkersUserLimits? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersUsageModelResponse {
        try await self.contract.accounts.workers.scripts.usageModel.replace(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.UsageModel.Request.Replace(usageModel: usageModel, userLimits: userLimits)
        )
    }
}
