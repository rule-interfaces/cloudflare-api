public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_7
public import Cloudflare_Contracts_10
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Email
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Workers.Script {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public var versions: Cloudflare.Path.Account.Workers.Script.Versions { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Workers.Script.Versions {
    public func get(deployable: Bool? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersVersionsListResponse {
        try await self.contract.accounts.workers.scripts.versions.get(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.GetAccountIdScriptNameQuery(deployable: deployable, page: page, perPage: perPage)
        )
    }

    public func create(
        metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create.Values.Metadata>,
        bindingsInherit: String? = nil,
        filesValue: [HTTP.Body.Multipart.File] = []
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersVersionsUploadResponse {
        try await self.contract.accounts.workers.scripts.versions.create(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.CreateQuery(bindingsInherit: bindingsInherit),
            CloudflareContracts10.Accounts.Workers.Scripts.Versions.Request.Create(metadata: metadata, filesValue: filesValue)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Deployment: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
        package let deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public func deployment(_ deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Workers.Script.Deployment {
        .init(contract: contract, accountId: accountId, scriptName: scriptName, deploymentId: deploymentId)
    }
}

extension Cloudflare.Path.Account.Workers.Script.Deployment {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameDeploymentId {
        try await self.contract.accounts.workers.scripts.deployments.get(accountId: self.accountId, scriptName: self.scriptName, deploymentId: self.deploymentId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon {
        try await self.contract.accounts.workers.scripts.deployments.delete(accountId: self.accountId, scriptName: self.scriptName, deploymentId: self.deploymentId)
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Secret: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
        package let secretName: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public func secret(_ secretName: String) -> Cloudflare.Path.Account.Workers.Script.Secret { .init(contract: contract, accountId: accountId, scriptName: scriptName, secretName: secretName) }
}

extension Cloudflare.Path.Account.Workers.Script.Secret {
    public func get(urlEncoded: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Reply.Get {
        try await self.contract.accounts.workers.scripts.secrets.get(
            accountId: self.accountId,
            scriptName: self.scriptName,
            secretName: self.secretName,
            CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Request.GetQuery(urlEncoded: urlEncoded)
        )
    }

    public func delete(urlEncoded: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult {
        try await self.contract.accounts.workers.scripts.secrets.delete(
            accountId: self.accountId,
            scriptName: self.scriptName,
            secretName: self.secretName,
            CloudflareContracts10.Accounts.Workers.Scripts.Secrets.Request.DeleteQuery(urlEncoded: urlEncoded)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Tail: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public func tail(_ id: String) -> Cloudflare.Path.Account.Workers.Script.Tail { .init(contract: contract, accountId: accountId, scriptName: scriptName, id: id) }
}

extension Cloudflare.Path.Account.Workers.Script.Tail {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon {
        try await self.contract.accounts.workers.scripts.tails.delete(accountId: self.accountId, scriptName: self.scriptName, id: self.id)
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public struct Version: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
        package let versionId: String
    }
}

extension Cloudflare.Path.Account.Workers.Script {
    public func version(_ versionId: String) -> Cloudflare.Path.Account.Workers.Script.Version { .init(contract: contract, accountId: accountId, scriptName: scriptName, versionId: versionId) }
}

extension Cloudflare.Path.Account.Workers.Script.Version {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorkersVersionsSingleResponse {
        try await self.contract.accounts.workers.scripts.versions.get(accountId: self.accountId, scriptName: self.scriptName, versionId: self.versionId)
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Service: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serviceName: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public func service(_ serviceName: String) -> Cloudflare.Path.Account.Workers.Service { .init(contract: contract, accountId: accountId, serviceName: serviceName) }
}

extension Cloudflare.Path.Account.Workers.Service {
    public struct Environments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serviceName: String
    }
}

extension Cloudflare.Path.Account.Workers.Service {
    public var environments: Cloudflare.Path.Account.Workers.Service.Environments { .init(contract: contract, accountId: accountId, serviceName: serviceName) }
}

extension Cloudflare.Path.Account.Workers.Service {
    public struct Environment: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serviceName: String
        package let environmentName: String
    }
}

extension Cloudflare.Path.Account.Workers.Service {
    public func environment(_ environmentName: String) -> Cloudflare.Path.Account.Workers.Service.Environment {
        .init(contract: contract, accountId: accountId, serviceName: serviceName, environmentName: environmentName)
    }
}

extension Cloudflare.Path.Account.Workers.Service.Environment {
    public struct Content: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serviceName: String
        package let environmentName: String
    }
}

extension Cloudflare.Path.Account.Workers.Service.Environment {
    public var content: Cloudflare.Path.Account.Workers.Service.Environment.Content { .init(contract: contract, accountId: accountId, serviceName: serviceName, environmentName: environmentName) }
}

extension Cloudflare.Path.Account.Workers.Service.Environment.Content {
    public func get() async throws(Cloudflare.Failure) -> [Byte]? {
        try await self.contract.accounts.workers.services.environments.content.get(accountId: self.accountId, serviceName: self.serviceName, environmentName: self.environmentName).body
    }

    public func replace(
        metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace.Values.Metadata>,
        filesValue: [HTTP.Body.Multipart.File] = [],
        cfWorkerBodyPart: String? = nil,
        cfWorkerMainModulePart: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptResponseSingle {
        try await self.contract.accounts.workers.services.environments.content.replace(
            accountId: self.accountId,
            serviceName: self.serviceName,
            environmentName: self.environmentName,
            CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.ReplaceHeaders(cfWorkerBodyPart: cfWorkerBodyPart, cfWorkerMainModulePart: cfWorkerMainModulePart),
            CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace(metadata: metadata, filesValue: filesValue)
        )
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]?> {
        try await self.contract.accounts.workers.services.environments.content.get(accountId: self.accountId, serviceName: self.serviceName, environmentName: self.environmentName)
    }
}

extension Cloudflare.Path.Account.Workers.Service.Environment {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serviceName: String
        package let environmentName: String
    }
}

extension Cloudflare.Path.Account.Workers.Service.Environment {
    public var settings: Cloudflare.Path.Account.Workers.Service.Environment.Settings { .init(contract: contract, accountId: accountId, serviceName: serviceName, environmentName: environmentName) }
}

extension Cloudflare.Path.Account.Workers.Service.Environment.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptSettingsResponse {
        try await self.contract.accounts.workers.services.environments.settings.get(accountId: self.accountId, serviceName: self.serviceName, environmentName: self.environmentName)
    }

    public func update(
        errors: [Cloudflare.Message],
        messages: [Cloudflare.Message],
        result: Cloudflare.WorkersScriptSettingsItem
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptSettingsResponse {
        try await self.contract.accounts.workers.services.environments.settings.update(
            accountId: self.accountId,
            serviceName: self.serviceName,
            environmentName: self.environmentName,
            CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Request.Update(errors: errors, messages: messages, result: result)
        )
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Worker: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public func worker(_ workerId: String) -> Cloudflare.Path.Account.Workers.Worker { .init(contract: contract, accountId: accountId, workerId: workerId) }
}

extension Cloudflare.Path.Account.Workers.Worker {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.Get {
        try await self.contract.accounts.workers.workers.get(accountId: self.accountId, workerId: self.workerId)
    }

    public func replace(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: String,
        logpush: Bool,
        name: String,
        observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.Observability,
        references: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.References,
        subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.Subdomain,
        tags: [String],
        tailConsumers: [Cloudflare.QueueProducers],
        updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Replace.PreviewsBaseConfig? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.Replace {
        try await self.contract.accounts.workers.workers.replace(
            accountId: self.accountId,
            workerId: self.workerId,
            CloudflareContracts10.Accounts.Workers.Workers.Request.Replace(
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

    public func update(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: String,
        logpush: Bool,
        name: String,
        observability: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.Observability,
        references: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.References,
        subdomain: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.Subdomain,
        tags: [String],
        tailConsumers: [Cloudflare.QueueProducers],
        updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        previewsBaseConfig: CloudflareContracts10.Accounts.Workers.Workers.Request.Update.PreviewsBaseConfig? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Reply.Update {
        try await self.contract.accounts.workers.workers.update(
            accountId: self.accountId,
            workerId: self.workerId,
            CloudflareContracts10.Accounts.Workers.Workers.Request.Update(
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

    public func delete(force: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon {
        try await self.contract.accounts.workers.workers.delete(accountId: self.accountId, workerId: self.workerId, CloudflareContracts10.Accounts.Workers.Workers.Request.DeleteQuery(force: force))
    }
}

extension Cloudflare.Path.Account.Workers.Worker {
    public struct Previews: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
    }
}

extension Cloudflare.Path.Account.Workers.Worker {
    public var previews: Cloudflare.Path.Account.Workers.Worker.Previews { .init(contract: contract, accountId: accountId, workerId: workerId) }
}

extension Cloudflare.Path.Account.Workers.Worker.Previews {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        orderBy: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.OrderBy? = nil,
        order: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery.Order? = nil,
        slug: String? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.List {
        try await self.contract.accounts.workers.workers.previews.list(
            accountId: self.accountId,
            workerId: self.workerId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ListQuery(page: page, perPage: perPage, orderBy: orderBy, order: order, slug: slug, name: name)
        )
    }

    public func create(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: String,
        logpush: Bool,
        name: String,
        observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create.Observability,
        slug: String,
        tags: [String],
        tailConsumers: [Cloudflare.QueueProducers],
        updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        urls: [String],
        ignoreBaseConfig: Bool? = nil,
        deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Create {
        try await self.contract.accounts.workers.workers.previews.create(
            accountId: self.accountId,
            workerId: self.workerId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.CreateQuery(ignoreBaseConfig: ignoreBaseConfig),
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Create(
                createdOn: createdOn,
                id: id,
                logpush: logpush,
                name: name,
                observability: observability,
                slug: slug,
                tags: tags,
                tailConsumers: tailConsumers,
                updatedOn: updatedOn,
                urls: urls,
                deployedOn: deployedOn
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Worker {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
    }
}

extension Cloudflare.Path.Account.Workers.Worker {
    public var versions: Cloudflare.Path.Account.Workers.Worker.Versions { .init(contract: contract, accountId: accountId, workerId: workerId) }
}

extension Cloudflare.Path.Account.Workers.Worker.Versions {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.List {
        try await self.contract.accounts.workers.workers.versions.list(
            accountId: self.accountId,
            workerId: self.workerId,
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        number: Int64,
        urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
        deploy: Bool? = nil,
        annotations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Annotations? = nil,
        assets: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Assets? = nil,
        authorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        authorId: String? = nil,
        bindings: [Cloudflare.WorkersBindingItem]? = nil,
        cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
        compatibilityDate: String? = nil,
        compatibilityFlags: [String]? = nil,
        containers: [Cloudflare.WorkersContainerItem]? = nil,
        env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
        exports: [String: Cloudflare.WorkersExportConfig]? = nil,
        exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
        limits: Cloudflare.Limits2? = nil,
        mainModule: String? = nil,
        migrationTag: String? = nil,
        migrations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.Migrations? = nil,
        modules: [Cloudflare.Modules]? = nil,
        packageDependencies: [Cloudflare.PackageDependencies]? = nil,
        placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
        source: String? = nil,
        startupTimeMs: Int64? = nil,
        usageModel: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create.UsageModel? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Create {
        try await self.contract.accounts.workers.workers.versions.create(
            accountId: self.accountId,
            workerId: self.workerId,
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.CreateQuery(deploy: deploy),
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Create(
                createdOn: createdOn,
                id: id,
                number: number,
                urls: urls,
                annotations: annotations,
                assets: assets,
                authorEmail: authorEmail,
                authorId: authorId,
                bindings: bindings,
                cacheOptions: cacheOptions,
                compatibilityDate: compatibilityDate,
                compatibilityFlags: compatibilityFlags,
                containers: containers,
                env: env,
                exports: exports,
                exportsReconciliation: exportsReconciliation,
                limits: limits,
                mainModule: mainModule,
                migrationTag: migrationTag,
                migrations: migrations,
                modules: modules,
                packageDependencies: packageDependencies,
                placement: placement,
                source: source,
                startupTimeMs: startupTimeMs,
                usageModel: usageModel
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Versions {
    public struct Latest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Versions {
    public var latest: Cloudflare.Path.Account.Workers.Worker.Versions.Latest { .init(contract: contract, accountId: accountId, workerId: workerId) }
}

extension Cloudflare.Path.Account.Workers.Worker.Versions.Latest {
    public func get(
        include: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.GetQuery.Include? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Get {
        try await self.contract.accounts.workers.workers.versions.latest.get(
            accountId: self.accountId,
            workerId: self.workerId,
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.GetQuery(include: include)
        )
    }

    public func update(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        number: Int64,
        urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
        deploy: Bool? = nil,
        annotations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Annotations? = nil,
        assets: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Assets? = nil,
        authorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        authorId: String? = nil,
        bindings: [Cloudflare.WorkersBindingItem]? = nil,
        cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
        compatibilityDate: String? = nil,
        compatibilityFlags: [String]? = nil,
        containers: [Cloudflare.WorkersContainerItem]? = nil,
        env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
        exports: [String: Cloudflare.WorkersExportConfig]? = nil,
        exportsReconciliation: Cloudflare.WorkersExportsReconciliationResult? = nil,
        limits: Cloudflare.Limits2? = nil,
        mainModule: String? = nil,
        migrationTag: String? = nil,
        migrations: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.Migrations? = nil,
        modules: [Cloudflare.Modules]? = nil,
        packageDependencies: [Cloudflare.PackageDependencies]? = nil,
        placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
        source: String? = nil,
        startupTimeMs: Int64? = nil,
        usageModel: CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update.UsageModel? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Reply.Update {
        try await self.contract.accounts.workers.workers.versions.latest.update(
            accountId: self.accountId,
            workerId: self.workerId,
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.UpdateQuery(deploy: deploy),
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Latest.Request.Update(
                createdOn: createdOn,
                id: id,
                number: number,
                urls: urls,
                annotations: annotations,
                assets: assets,
                authorEmail: authorEmail,
                authorId: authorId,
                bindings: bindings,
                cacheOptions: cacheOptions,
                compatibilityDate: compatibilityDate,
                compatibilityFlags: compatibilityFlags,
                containers: containers,
                env: env,
                exports: exports,
                exportsReconciliation: exportsReconciliation,
                limits: limits,
                mainModule: mainModule,
                migrationTag: migrationTag,
                migrations: migrations,
                modules: modules,
                packageDependencies: packageDependencies,
                placement: placement,
                source: source,
                startupTimeMs: startupTimeMs,
                usageModel: usageModel
            )
        )
    }
}
