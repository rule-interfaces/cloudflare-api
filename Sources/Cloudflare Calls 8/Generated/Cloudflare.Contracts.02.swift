public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_7
public import Cloudflare_Contracts_10
public import Cloudflare_Contracts_30
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Workers.Worker {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
        package let previewId: String
    }
}

extension Cloudflare.Path.Account.Workers.Worker {
    public func preview(_ previewId: String) -> Cloudflare.Path.Account.Workers.Worker.Preview { .init(contract: contract, accountId: accountId, workerId: workerId, previewId: previewId) }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Get {
        try await self.contract.accounts.workers.workers.previews.get(accountId: self.accountId, workerId: self.workerId, previewId: self.previewId)
    }

    public func replace(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: String,
        logpush: Bool,
        name: String,
        observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace.Observability,
        slug: String,
        tags: [String],
        tailConsumers: [Cloudflare.QueueProducers],
        updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        urls: [String],
        ignoreBaseConfig: Bool? = nil,
        deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Replace {
        try await self.contract.accounts.workers.workers.previews.replace(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.ReplaceQuery(ignoreBaseConfig: ignoreBaseConfig),
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Replace(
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

    public func update(
        createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        id: String,
        logpush: Bool,
        name: String,
        observability: CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update.Observability,
        slug: String,
        tags: [String],
        tailConsumers: [Cloudflare.QueueProducers],
        updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        urls: [String],
        deployedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Reply.Update {
        try await self.contract.accounts.workers.workers.previews.update(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.Update(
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

    public func delete(force: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon {
        try await self.contract.accounts.workers.workers.previews.delete(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Request.DeleteQuery(force: force)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview {
    public struct Deployments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
        package let previewId: String
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview {
    public var deployments: Cloudflare.Path.Account.Workers.Worker.Preview.Deployments { .init(contract: contract, accountId: accountId, workerId: workerId, previewId: previewId) }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview.Deployments {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.List {
        try await self.contract.accounts.workers.workers.previews.deployments.list(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        annotations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.Annotations? = nil,
        assets: Cloudflare.WorkersAssets? = nil,
        bindings: [Cloudflare.WorkersBindingItem]? = nil,
        cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
        compatibilityDate: String? = nil,
        compatibilityFlags: [String]? = nil,
        containers: [Cloudflare.WorkersContainerItem]? = nil,
        env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
        exports: [String: Cloudflare.WorkersExportConfig]? = nil,
        limits: Cloudflare.Limits2? = nil,
        mainModule: String? = nil,
        migrations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.Migrations? = nil,
        placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
        usageModel: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create.UsageModel? = nil,
        modules: [Cloudflare.Modules]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Create {
        try await self.contract.accounts.workers.workers.previews.deployments.create(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Create(
                annotations: annotations,
                assets: assets,
                bindings: bindings,
                cacheOptions: cacheOptions,
                compatibilityDate: compatibilityDate,
                compatibilityFlags: compatibilityFlags,
                containers: containers,
                env: env,
                exports: exports,
                limits: limits,
                mainModule: mainModule,
                migrations: migrations,
                placement: placement,
                usageModel: usageModel,
                modules: modules
            )
        )
    }

    public func createMultipart(
        metadata: Cloudflare.Encoded<Cloudflare.WorkersPreviewDeploymentConfig>,
        filesValue: [HTTP.Body.Multipart.File] = []
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.CreateMultipart {
        try await self.contract.accounts.workers.workers.previews.deployments.createMultipart(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.CreateMultipart(metadata: metadata, filesValue: filesValue)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview.Deployments {
    public struct Latest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
        package let previewId: String
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview.Deployments {
    public var latest: Cloudflare.Path.Account.Workers.Worker.Preview.Deployments.Latest { .init(contract: contract, accountId: accountId, workerId: workerId, previewId: previewId) }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview.Deployments.Latest {
    public func update(
        annotations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.Annotations? = nil,
        assets: Cloudflare.WorkersAssets? = nil,
        bindings: [Cloudflare.WorkersBindingItem]? = nil,
        cacheOptions: Cloudflare.WorkersCacheOptions? = nil,
        compatibilityDate: String? = nil,
        compatibilityFlags: [String]? = nil,
        containers: [Cloudflare.WorkersContainerItem]? = nil,
        env: [String: Cloudflare.WorkersEnvBindingItem]? = nil,
        exports: [String: Cloudflare.WorkersExportConfig]? = nil,
        limits: Cloudflare.Limits2? = nil,
        mainModule: String? = nil,
        migrations: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.Migrations? = nil,
        placement: Cloudflare.WorkersPlacementInfoNoStatus? = nil,
        usageModel: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update.UsageModel? = nil,
        modules: [Cloudflare.Modules]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Reply.Update {
        try await self.contract.accounts.workers.workers.previews.deployments.latest.update(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Latest.Request.Update(
                annotations: annotations,
                assets: assets,
                bindings: bindings,
                cacheOptions: cacheOptions,
                compatibilityDate: compatibilityDate,
                compatibilityFlags: compatibilityFlags,
                containers: containers,
                env: env,
                exports: exports,
                limits: limits,
                mainModule: mainModule,
                migrations: migrations,
                placement: placement,
                usageModel: usageModel,
                modules: modules
            )
        )
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview {
    public struct Deployment: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
        package let previewId: String
        package let deploymentId: String
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview {
    public func deployment(_ deploymentId: String) -> Cloudflare.Path.Account.Workers.Worker.Preview.Deployment {
        .init(contract: contract, accountId: accountId, workerId: workerId, previewId: previewId, deploymentId: deploymentId)
    }
}

extension Cloudflare.Path.Account.Workers.Worker.Preview.Deployment {
    public func get(
        include: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.GetQuery.Include? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.Get {
        try await self.contract.accounts.workers.workers.previews.deployments.get(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            deploymentId: self.deploymentId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.GetQuery(include: include)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon {
        try await self.contract.accounts.workers.workers.previews.deployments.delete(accountId: self.accountId, workerId: self.workerId, previewId: self.previewId, deploymentId: self.deploymentId)
    }

    public func profile(
        durationMs: Int32,
        actorId: String? = nil,
        namespaceId: String? = nil,
        profileType: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile.ProfileType? = nil
    ) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.workers.workers.previews.deployments.profile(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            deploymentId: self.deploymentId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile(durationMs: durationMs, actorId: actorId, namespaceId: namespaceId, profileType: profileType)
        ).body
    }

    public func profileReply(
        durationMs: Int32,
        actorId: String? = nil,
        namespaceId: String? = nil,
        profileType: CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile.ProfileType? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Reply.ProfileHeaders, [Byte]> {
        try await self.contract.accounts.workers.workers.previews.deployments.profile(
            accountId: self.accountId,
            workerId: self.workerId,
            previewId: self.previewId,
            deploymentId: self.deploymentId,
            CloudflareContracts10.Accounts.Workers.Workers.Previews.Deployments.Request.Profile(durationMs: durationMs, actorId: actorId, namespaceId: namespaceId, profileType: profileType)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Worker {
    public struct Version: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workerId: String
        package let versionId: String
    }
}

extension Cloudflare.Path.Account.Workers.Worker {
    public func version(_ versionId: String) -> Cloudflare.Path.Account.Workers.Worker.Version { .init(contract: contract, accountId: accountId, workerId: workerId, versionId: versionId) }
}

extension Cloudflare.Path.Account.Workers.Worker.Version {
    public func get(
        include: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.GetQuery.Include? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.Get {
        try await self.contract.accounts.workers.workers.versions.get(
            accountId: self.accountId,
            workerId: self.workerId,
            versionId: self.versionId,
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.GetQuery(include: include)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon {
        try await self.contract.accounts.workers.workers.versions.delete(accountId: self.accountId, workerId: self.workerId, versionId: self.versionId)
    }

    public func profile(
        durationMs: Int32,
        actorId: String? = nil,
        namespaceId: String? = nil,
        profileType: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile.ProfileType? = nil
    ) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.workers.workers.versions.profile(
            accountId: self.accountId,
            workerId: self.workerId,
            versionId: self.versionId,
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile(durationMs: durationMs, actorId: actorId, namespaceId: namespaceId, profileType: profileType)
        ).body
    }

    public func profileReply(
        durationMs: Int32,
        actorId: String? = nil,
        namespaceId: String? = nil,
        profileType: CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile.ProfileType? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts10.Accounts.Workers.Workers.Versions.Reply.ProfileHeaders, [Byte]> {
        try await self.contract.accounts.workers.workers.versions.profile(
            accountId: self.accountId,
            workerId: self.workerId,
            versionId: self.versionId,
            CloudflareContracts10.Accounts.Workers.Workers.Versions.Request.Profile(durationMs: durationMs, actorId: actorId, namespaceId: namespaceId, profileType: profileType)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Workflows: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var workflows: Cloudflare.Path.Account.Workflows { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workflows {
    public func list(perPage: Int64? = nil, page: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Reply.List {
        try await self.contract.accounts.workflows.list(accountId: self.accountId, CloudflareContracts30.Accounts.Workflows.Request.ListQuery(perPage: perPage, page: page, search: search))
    }
}

extension Cloudflare.Path.Account.Workflows {
    public struct Concurrency: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workflows {
    public var concurrency: Cloudflare.Path.Account.Workflows.Concurrency { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workflows.Concurrency {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.List {
        try await self.contract.accounts.workflows.concurrency.list(accountId: self.accountId, CloudflareContracts30.Accounts.Workflows.Concurrency.Request.ListQuery(perPage: perPage, page: page))
    }

    public func create(limit: Int64, name: String, grouped: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorCreateConcurrencyKeyReply {
        try await self.contract.accounts.workflows.concurrency.create(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.Workflows.Concurrency.Request.Create(limit: limit, name: name, grouped: grouped)
        )
    }
}

extension Cloudflare.Path.Account.Workflows {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workflows {
    public var settings: Cloudflare.Path.Account.Workflows.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workflows.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorGetWorkflowSettingsReply { try await self.contract.accounts.workflows.settings.get(accountId: self.accountId) }

    public func update(defaultRetention: Cloudflare.DefaultRetention2? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorGetWorkflowSettingsReply {
        try await self.contract.accounts.workflows.settings.update(accountId: self.accountId, CloudflareContracts30.Accounts.Workflows.Settings.Request.Update(defaultRetention: defaultRetention))
    }
}

extension Cloudflare.Path.Account.Workflows {
    public struct Key: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let keyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Workflows {
    public func key(_ keyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Workflows.Key { .init(contract: contract, accountId: accountId, keyId: keyId) }
}

extension Cloudflare.Path.Account.Workflows.Key {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Concurrency.Reply.Get {
        try await self.contract.accounts.workflows.concurrency.get(accountId: self.accountId, keyId: self.keyId)
    }

    public func update(limit: Int64) async throws(Cloudflare.Failure) -> Cloudflare.WorCreateConcurrencyKeyReply {
        try await self.contract.accounts.workflows.concurrency.update(accountId: self.accountId, keyId: self.keyId, CloudflareContracts30.Accounts.Workflows.Concurrency.Request.Update(limit: limit))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorDeleteConcurrencyKeyReply {
        try await self.contract.accounts.workflows.concurrency.delete(accountId: self.accountId, keyId: self.keyId)
    }
}

extension Cloudflare.Path.Account {
    public struct Zerotrust: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var zerotrust: Cloudflare.Path.Account.Zerotrust { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust {
    public struct ConnectivitySettings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust {
    public var connectivitySettings: Cloudflare.Path.Account.Zerotrust.ConnectivitySettings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.ConnectivitySettings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelZeroTrustConnectivitySettingsResponse {
        try await self.contract.accounts.zerotrust.connectivitySettings.get(accountId: self.accountId)
    }

    public func update(icmpProxyEnabled: Bool? = nil, offrampWarpEnabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelZeroTrustConnectivitySettingsResponse {
        try await self.contract.accounts.zerotrust.connectivitySettings.update(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Request.Update(icmpProxyEnabled: icmpProxyEnabled, offrampWarpEnabled: offrampWarpEnabled)
        )
    }
}

extension Cloudflare.Path.Account.Zerotrust {
    public struct Region: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust {
    public var region: Cloudflare.Path.Account.Zerotrust.Region { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Region {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelActiveAccountRegionResponseSingle { try await self.contract.accounts.zerotrust.region.get(accountId: self.accountId) }

    public func replace(regionKey: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelActiveAccountRegionResponseSingle {
        try await self.contract.accounts.zerotrust.region.replace(accountId: self.accountId, CloudflareContracts30.Accounts.Zerotrust.Region.Request.Replace(regionKey: regionKey))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelActiveAccountRegionResponseSingle { try await self.contract.accounts.zerotrust.region.delete(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Zerotrust {
    public struct Regions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust {
    public var regions: Cloudflare.Path.Account.Zerotrust.Regions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Regions {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.TunnelAccountRegionResponseCollection { try await self.contract.accounts.zerotrust.regions.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Zerotrust {
    public struct Routes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust {
    public var routes: Cloudflare.Path.Account.Zerotrust.Routes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Routes {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust.Routes {
    public var hostname: Cloudflare.Path.Account.Zerotrust.Routes.Hostname { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Routes.Hostname {
    public func list(
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        hostname: String? = nil,
        matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.ListQuery.MatchType? = nil,
        hostnameSuffix: String? = nil,
        tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        comment: String? = nil,
        existedAt: String? = nil,
        isDeleted: Bool? = nil,
        perPage: Int64? = nil,
        page: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseCollection {
        try await self.contract.accounts.zerotrust.routes.hostname.list(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.ListQuery(
                id: id,
                hostname: hostname,
                matchType: matchType,
                hostnameSuffix: hostnameSuffix,
                tunnelId: tunnelId,
                comment: comment,
                existedAt: existedAt,
                isDeleted: isDeleted,
                perPage: perPage,
                page: page
            )
        )
    }

    public func create(
        comment: String? = nil,
        hostname: String? = nil,
        matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Create.MatchType? = nil,
        tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseSingle {
        try await self.contract.accounts.zerotrust.routes.hostname.create(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Create(comment: comment, hostname: hostname, matchType: matchType, tunnelId: tunnelId)
        )
    }
}

extension Cloudflare.Path.Account.Zerotrust.Routes.Hostname {
    public struct Resolve: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust.Routes.Hostname {
    public var resolve: Cloudflare.Path.Account.Zerotrust.Routes.Hostname.Resolve { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Routes.Hostname {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let hostname: String
    }
}

extension Cloudflare.Path.Account.Zerotrust.Routes.Hostname {
    public func hostname(_ hostname: String) -> Cloudflare.Path.Account.Zerotrust.Routes.Hostname.Hostname { .init(contract: contract, accountId: accountId, hostname: hostname) }
}

extension Cloudflare.Path.Account.Zerotrust.Routes.Hostname.Hostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResolutionResponse {
        try await self.contract.accounts.zerotrust.routes.hostname.resolve.get(accountId: self.accountId, hostname: self.hostname)
    }
}
