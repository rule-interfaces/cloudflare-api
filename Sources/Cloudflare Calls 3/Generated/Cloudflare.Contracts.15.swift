public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_15
public import Cloudflare_Contracts_16
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public struct Previews: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptTag: String
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public var previews: Cloudflare.Path.Account.Builds.ScriptTag.Previews { .init(contract: contract, accountId: accountId, scriptTag: scriptTag) }
}

extension Cloudflare.Path.Account.Builds.ScriptTag.Previews {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.List {
        try await self.contract.accounts.builds.workers.previews.list(
            accountId: self.accountId,
            scriptTag: self.scriptTag,
            CloudflareContracts15.Accounts.Builds.Workers.Previews.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public struct Build: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptTag: String
        package let buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public func build(_ buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Builds.ScriptTag.Build {
        .init(contract: contract, accountId: accountId, scriptTag: scriptTag, buildUuid: buildUuid)
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag.Build {
    public func retry() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.Retry {
        try await self.contract.accounts.builds.workers.builds.retry(accountId: self.accountId, scriptTag: self.scriptTag, buildUuid: self.buildUuid)
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptTag: String
        package let previewId: String
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public func preview(_ previewId: String) -> Cloudflare.Path.Account.Builds.ScriptTag.Preview { .init(contract: contract, accountId: accountId, scriptTag: scriptTag, previewId: previewId) }
}

extension Cloudflare.Path.Account.Builds.ScriptTag.Preview {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.Get {
        try await self.contract.accounts.builds.workers.previews.get(accountId: self.accountId, scriptTag: self.scriptTag, previewId: self.previewId)
    }

    public func update(
        autoBuild: Bool? = nil,
        autoDelete: Bool? = nil,
        branch: String? = nil,
        settings: Cloudflare.BuildsUpdateWorkerBuildSettingsInput? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Reply.Update {
        try await self.contract.accounts.builds.workers.previews.update(
            accountId: self.accountId,
            scriptTag: self.scriptTag,
            previewId: self.previewId,
            CloudflareContracts15.Accounts.Builds.Workers.Previews.Request.Update(autoBuild: autoBuild, autoDelete: autoDelete, branch: branch, settings: settings)
        )
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag.Preview {
    public struct Builds: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptTag: String
        package let previewId: String
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag.Preview {
    public var builds: Cloudflare.Path.Account.Builds.ScriptTag.Preview.Builds { .init(contract: contract, accountId: accountId, scriptTag: scriptTag, previewId: previewId) }
}

extension Cloudflare.Path.Account.Builds.ScriptTag.Preview.Builds {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply.List {
        try await self.contract.accounts.builds.workers.previews.builds.list(
            accountId: self.accountId,
            scriptTag: self.scriptTag,
            previewId: self.previewId,
            CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        branch: String? = nil,
        commitHash: String? = nil,
        seedRepo: Cloudflare.BuildsBuildSeedRepoInput? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Reply.Create {
        try await self.contract.accounts.builds.workers.previews.builds.create(
            accountId: self.accountId,
            scriptTag: self.scriptTag,
            previewId: self.previewId,
            CloudflareContracts15.Accounts.Builds.Workers.Previews.Builds.Request.Create(branch: branch, commitHash: commitHash, seedRepo: seedRepo)
        )
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Script: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public func script(_ scriptName: String) -> Cloudflare.Path.Account.Builds.Script { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Builds.Script {
    public struct DeployHooks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Builds.Script {
    public var deployHooks: Cloudflare.Path.Account.Builds.Script.DeployHooks { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Builds.Script.DeployHooks {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.List {
        try await self.contract.accounts.builds.workers.deployHooks.list(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func create(branch: String, deployHookName: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Create {
        try await self.contract.accounts.builds.workers.deployHooks.create(
            accountId: self.accountId,
            scriptName: self.scriptName,
            CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Request.Create(branch: branch, deployHookName: deployHookName)
        )
    }
}

extension Cloudflare.Path.Account.Builds.Script {
    public struct DeployHook: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
        package let deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds.Script {
    public func deployHook(_ deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Builds.Script.DeployHook {
        .init(contract: contract, accountId: accountId, scriptName: scriptName, deployHookUuid: deployHookUuid)
    }
}

extension Cloudflare.Path.Account.Builds.Script.DeployHook {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Get {
        try await self.contract.accounts.builds.workers.deployHooks.get(accountId: self.accountId, scriptName: self.scriptName, deployHookUuid: self.deployHookUuid)
    }

    public func replace(branch: String, deployHookName: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Replace {
        try await self.contract.accounts.builds.workers.deployHooks.replace(
            accountId: self.accountId,
            scriptName: self.scriptName,
            deployHookUuid: self.deployHookUuid,
            CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Request.Replace(branch: branch, deployHookName: deployHookName)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.DeployHooks.Reply.Delete {
        try await self.contract.accounts.builds.workers.deployHooks.delete(accountId: self.accountId, scriptName: self.scriptName, deployHookUuid: self.deployHookUuid)
    }
}

extension Cloudflare.Path.Account {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var bulk: Cloudflare.Path.Account.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Bulk {
    public struct Subscriptions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Bulk {
    public var subscriptions: Cloudflare.Path.Account.Bulk.Subscriptions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Bulk.Subscriptions {
    public func create(
        idempKey: String? = nil,
        couponCode: String? = nil,
        paymentHoldId: Int64? = nil,
        subscriptions: [Cloudflare.BillSubsSubscriptionV2]? = nil,
        userIsOnSession: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsBulkAccountSubscriptionResponse {
        try await self.contract.accounts.bulk.subscriptions.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.Bulk.Subscriptions.Request.CreateQuery(idempKey: idempKey),
            CloudflareContracts15.Accounts.Bulk.Subscriptions.Request.Create(couponCode: couponCode, paymentHoldId: paymentHoldId, subscriptions: subscriptions, userIsOnSession: userIsOnSession)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Calls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var calls: Cloudflare.Path.Account.Calls { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Calls {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Calls {
    public var apps: Cloudflare.Path.Account.Calls.Apps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Calls.Apps {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseCollection { try await self.contract.accounts.calls.apps.list(accountId: self.accountId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingleWithSecret {
        try await self.contract.accounts.calls.apps.create(accountId: self.accountId, CloudflareContracts16.Accounts.Calls.Apps.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Calls {
    public struct TurnKeys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Calls {
    public var turnKeys: Cloudflare.Path.Account.Calls.TurnKeys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Calls.TurnKeys {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyCollection { try await self.contract.accounts.calls.turnKeys.list(accountId: self.accountId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeySingleWithSecret {
        try await self.contract.accounts.calls.turnKeys.create(accountId: self.accountId, CloudflareContracts16.Accounts.Calls.TurnKeys.Request.Create(name: name))
    }
}

extension Cloudflare.Path.Account.Calls {
    public struct App: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Calls {
    public func app(_ appId: String) -> Cloudflare.Path.Account.Calls.App { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Calls.App {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle { try await self.contract.accounts.calls.apps.get(accountId: self.accountId, appId: self.appId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle {
        try await self.contract.accounts.calls.apps.replace(accountId: self.accountId, appId: self.appId, CloudflareContracts16.Accounts.Calls.Apps.Request.Replace(name: name))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CallsAppResponseSingle { try await self.contract.accounts.calls.apps.delete(accountId: self.accountId, appId: self.appId) }
}

extension Cloudflare.Path.Account.Calls.App {
    public struct Secrets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Calls.App {
    public var secrets: Cloudflare.Path.Account.Calls.App.Secrets { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Calls.App.Secrets {
    public struct Rotate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let appId: String
    }
}

extension Cloudflare.Path.Account.Calls.App.Secrets {
    public var rotate: Cloudflare.Path.Account.Calls.App.Secrets.Rotate { .init(contract: contract, accountId: accountId, appId: appId) }
}

extension Cloudflare.Path.Account.Calls.App.Secrets.Rotate {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(Cloudflare.Failure) -> Cloudflare.CallsAppSecretRotationResponse {
        try await self.contract.accounts.calls.apps.secrets.rotate.create(accountId: self.accountId, appId: self.appId).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply() async throws(Cloudflare.Failure)
        -> HTTP.Reply.Message<CloudflareContracts16.Accounts.Calls.Apps.Secrets.Rotate.Reply.CreateHeaders, Cloudflare.CallsAppSecretRotationResponse>
    {
        try await self.contract.accounts.calls.apps.secrets.rotate.create(accountId: self.accountId, appId: self.appId)
    }
}

extension Cloudflare.Path.Account.Calls {
    public struct Key: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let keyId: String
    }
}

extension Cloudflare.Path.Account.Calls {
    public func key(_ keyId: String) -> Cloudflare.Path.Account.Calls.Key { .init(contract: contract, accountId: accountId, keyId: keyId) }
}

extension Cloudflare.Path.Account.Calls.Key {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle { try await self.contract.accounts.calls.turnKeys.get(accountId: self.accountId, keyId: self.keyId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle {
        try await self.contract.accounts.calls.turnKeys.replace(accountId: self.accountId, keyId: self.keyId, CloudflareContracts16.Accounts.Calls.TurnKeys.Request.Replace(name: name))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CallsTurnKeyResponseSingle {
        try await self.contract.accounts.calls.turnKeys.delete(accountId: self.accountId, keyId: self.keyId)
    }
}

extension Cloudflare.Path.Account {
    public struct CfdTunnel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var cfdTunnel: Cloudflare.Path.Account.CfdTunnel { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CfdTunnel {
    public func list(
        name: String? = nil,
        isDeleted: Bool? = nil,
        existedAt: String? = nil,
        uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        wasActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        wasInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includePrefix: String? = nil,
        excludePrefix: String? = nil,
        status: CloudflareContracts16.Accounts.CfdTunnel.Request.ListQuery.Status? = nil,
        perPage: Int64? = nil,
        page: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseCollection {
        try await self.contract.accounts.cfdTunnel.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.CfdTunnel.Request.ListQuery(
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

    public func create(
        name: String,
        configSrc: CloudflareContracts16.Accounts.CfdTunnel.Request.Create.ConfigSrc? = nil,
        tunnelSecret: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseSingle {
        try await self.contract.accounts.cfdTunnel.create(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.CfdTunnel.Request.Create(name: name, configSrc: configSrc, tunnelSecret: tunnelSecret)
        )
    }
}

extension Cloudflare.Path.Account.CfdTunnel {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CfdTunnel {
    public func callAsFunction(_ tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CfdTunnel.Item { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseSingle {
        try await self.contract.accounts.cfdTunnel.get(accountId: self.accountId, tunnelId: self.tunnelId)
    }

    public func update(name: String? = nil, tunnelSecret: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseSingle {
        try await self.contract.accounts.cfdTunnel.update(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts16.Accounts.CfdTunnel.Request.Update(name: name, tunnelSecret: tunnelSecret)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseSingle {
        try await self.contract.accounts.cfdTunnel.delete(accountId: self.accountId, tunnelId: self.tunnelId)
    }

    public func management(resources: [String]) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelResponseToken {
        try await self.contract.accounts.cfdTunnel.management(accountId: self.accountId, tunnelId: self.tunnelId, CloudflareContracts16.Accounts.CfdTunnel.Request.Management(resources: resources))
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public struct Configurations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public var configurations: Cloudflare.Path.Account.CfdTunnel.Item.Configurations { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.CfdTunnel.Item.Configurations {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelConfigurationResponse {
        try await self.contract.accounts.cfdTunnel.configurations.get(accountId: self.accountId, tunnelId: self.tunnelId)
    }

    public func replace(config: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace.Config? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelConfigurationResponse {
        try await self.contract.accounts.cfdTunnel.configurations.replace(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace(config: config)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete {
        try await self.contract.accounts.cfdTunnel.configurations.delete(accountId: self.accountId, tunnelId: self.tunnelId)
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public struct Connections: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public var connections: Cloudflare.Path.Account.CfdTunnel.Item.Connections { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.CfdTunnel.Item.Connections {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelConnectionsResponse {
        try await self.contract.accounts.cfdTunnel.connections.list(accountId: self.accountId, tunnelId: self.tunnelId)
    }

    public func delete(clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelEmptyResponse {
        try await self.contract.accounts.cfdTunnel.connections.delete(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts16.Accounts.CfdTunnel.Connections.Request.DeleteQuery(clientId: clientId)
        )
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public struct Connectors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public var connectors: Cloudflare.Path.Account.CfdTunnel.Item.Connectors { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CfdTunnel.Item {
    public var token: Cloudflare.Path.Account.CfdTunnel.Item.Token { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.CfdTunnel.Item.Token {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelResponseToken {
        try await self.contract.accounts.cfdTunnel.token.get(accountId: self.accountId, tunnelId: self.tunnelId)
    }
}
