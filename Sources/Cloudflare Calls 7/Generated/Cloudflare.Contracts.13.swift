public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_30
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_9
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9562

extension Cloudflare.Path.Account.WarpConnector {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector {
    public func callAsFunction(_ tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.WarpConnector.Item {
        .init(contract: contract, accountId: accountId, tunnelId: tunnelId)
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseSingle {
        try await self.contract.accounts.warpConnector.get(accountId: self.accountId, tunnelId: self.tunnelId)
    }

    public func update(name: String? = nil, tunnelSecret: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseSingle {
        try await self.contract.accounts.warpConnector.update(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts30.Accounts.WarpConnector.Request.Update(name: name, tunnelSecret: tunnelSecret)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseSingle {
        try await self.contract.accounts.warpConnector.delete(accountId: self.accountId, tunnelId: self.tunnelId)
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public struct Configurations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public var configurations: Cloudflare.Path.Account.WarpConnector.Item.Configurations { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.WarpConnector.Item.Configurations {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelMeshConfigurationResponseSingle {
        try await self.contract.accounts.warpConnector.configurations.get(accountId: self.accountId, tunnelId: self.tunnelId)
    }

    public func replace(
        haMode: CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.HaMode,
        config: CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.Config? = nil,
        natMode: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelMeshConfigurationResponseSingle {
        try await self.contract.accounts.warpConnector.configurations.replace(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace(haMode: haMode, config: config, natMode: natMode)
        )
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public struct Connections: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public var connections: Cloudflare.Path.Account.WarpConnector.Item.Connections { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.WarpConnector.Item.Connections {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse {
        try await self.contract.accounts.warpConnector.connections.list(accountId: self.accountId, tunnelId: self.tunnelId)
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public struct Connectors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public var connectors: Cloudflare.Path.Account.WarpConnector.Item.Connectors { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public struct Failover: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public var failover: Cloudflare.Path.Account.WarpConnector.Item.Failover { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.WarpConnector.Item.Failover {
    public func replace(clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelEmptyResponse {
        try await self.contract.accounts.warpConnector.failover.replace(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts30.Accounts.WarpConnector.Failover.Request.Replace(clientId: clientId)
        )
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public struct Hostnames: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public var hostnames: Cloudflare.Path.Account.WarpConnector.Item.Hostnames { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.WarpConnector.Item.Hostnames {
    public func list(
        hostname: String? = nil,
        canonical: Bool? = nil,
        isDeleted: Bool? = nil,
        perPage: Int64? = nil,
        page: Double? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseCollection {
        try await self.contract.accounts.warpConnector.hostnames.list(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.ListQuery(hostname: hostname, canonical: canonical, isDeleted: isDeleted, perPage: perPage, page: page)
        )
    }

    public func create(hostname: String, canonical: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle {
        try await self.contract.accounts.warpConnector.hostnames.create(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.Create(hostname: hostname, canonical: canonical)
        )
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public var token: Cloudflare.Path.Account.WarpConnector.Item.Token { .init(contract: contract, accountId: accountId, tunnelId: tunnelId) }
}

extension Cloudflare.Path.Account.WarpConnector.Item.Token {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelResponseToken {
        try await self.contract.accounts.warpConnector.token.get(accountId: self.accountId, tunnelId: self.tunnelId)
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public struct Connector: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let connectorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public func connector(_ connectorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.WarpConnector.Item.Connector {
        .init(contract: contract, accountId: accountId, tunnelId: tunnelId, connectorId: connectorId)
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item.Connector {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelWarpConnectorClientResponse {
        try await self.contract.accounts.warpConnector.connectors.get(accountId: self.accountId, tunnelId: self.tunnelId, connectorId: self.connectorId)
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public struct Hostname: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let hostnameId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item {
    public func hostname(_ hostnameId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.WarpConnector.Item.Hostname {
        .init(contract: contract, accountId: accountId, tunnelId: tunnelId, hostnameId: hostnameId)
    }
}

extension Cloudflare.Path.Account.WarpConnector.Item.Hostname {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle {
        try await self.contract.accounts.warpConnector.hostnames.get(accountId: self.accountId, tunnelId: self.tunnelId, hostnameId: self.hostnameId)
    }

    public func update(canonical: Bool? = nil, hostname: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle {
        try await self.contract.accounts.warpConnector.hostnames.update(
            accountId: self.accountId,
            tunnelId: self.tunnelId,
            hostnameId: self.hostnameId,
            CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.Update(canonical: canonical, hostname: hostname)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle {
        try await self.contract.accounts.warpConnector.hostnames.delete(accountId: self.accountId, tunnelId: self.tunnelId, hostnameId: self.hostnameId)
    }
}

extension Cloudflare.Path.Account {
    public struct Workers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var workers: Cloudflare.Path.Account.Workers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers {
    public struct AccountSettings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var accountSettings: Cloudflare.Path.Account.Workers.AccountSettings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.AccountSettings {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Get {
        try await self.contract.accounts.workers.accountSettings.get(accountId: self.accountId)
    }

    public func replace(defaultUsageModel: String? = nil, greenCompute: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.AccountSettings.Reply.Replace {
        try await self.contract.accounts.workers.accountSettings.replace(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.AccountSettings.Request.Replace(defaultUsageModel: defaultUsageModel, greenCompute: greenCompute)
        )
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Assets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var assets: Cloudflare.Path.Account.Workers.Assets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Assets {
    public struct Upload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Assets {
    public var upload: Cloudflare.Path.Account.Workers.Assets.Upload { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Assets.Upload {
    public func create(
        _ query: CloudflareContracts9.Accounts.Workers.Assets.Upload.Request.CreateQuery,
        _ request: HTTP.Body.Media
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply.CreateReply {
        try await self.contract.accounts.workers.assets.upload.create(accountId: self.accountId, query, request).body
    }

    public func createReply(
        _ query: CloudflareContracts9.Accounts.Workers.Assets.Upload.Request.CreateQuery,
        _ request: HTTP.Body.Media
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts9.Accounts.Workers.Assets.Upload.Reply.CreateReply> {
        try await self.contract.accounts.workers.assets.upload.create(accountId: self.accountId, query, request)
    }
}

extension Cloudflare.Path.Account.Workers {
    public struct Dispatch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers {
    public var dispatch: Cloudflare.Path.Account.Workers.Dispatch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Dispatch {
    public struct Namespaces: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch {
    public var namespaces: Cloudflare.Path.Account.Workers.Dispatch.Namespaces { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Workers.Dispatch.Namespaces {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceListResponse { try await self.contract.accounts.workers.dispatch.namespaces.list(accountId: self.accountId) }

    public func create(name: String? = nil, trustedWorkers: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceSingleResponse {
        try await self.contract.accounts.workers.dispatch.namespaces.create(
            accountId: self.accountId,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Create(name: name, trustedWorkers: trustedWorkers)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch {
    public struct DispatchNamespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch {
    public func dispatchNamespace(_ dispatchNamespace: String) -> Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceSingleResponse {
        try await self.contract.accounts.workers.dispatch.namespaces.get(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace)
    }

    public func replace(name: String? = nil, trustedWorkers: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceSingleResponse {
        try await self.contract.accounts.workers.dispatch.namespaces.replace(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Replace(name: name, trustedWorkers: trustedWorkers)
        )
    }

    public func update(name: String? = nil, trustedWorkers: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceSingleResponse {
        try await self.contract.accounts.workers.dispatch.namespaces.update(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Update(name: name, trustedWorkers: trustedWorkers)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult {
        try await self.contract.accounts.workers.dispatch.namespaces.delete(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace {
    public struct Scripts: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace {
    public var scripts: Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Scripts { .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace) }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Scripts {
    public func list(tags: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.List {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.list(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ListQuery(tags: tags)
        )
    }

    public func delete(tags: String, limit: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceScriptDeleteBulkResponse {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.delete(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.DeleteAccountIdDispatchNamespaceQuery(tags: tags, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace {
    public struct Script: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace {
    public func script(_ scriptName: String) -> Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceScriptResponseSingle {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.get(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName)
    }

    public func replace(
        metadata: Cloudflare.Encoded<Cloudflare.WorkersMultipartScriptMetadata>,
        bindingsInherit: String? = nil,
        filesValue: [HTTP.Body.Multipart.File] = []
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.Replace {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.replace(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceQuery(bindingsInherit: bindingsInherit),
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.Replace(metadata: metadata, filesValue: filesValue)
        )
    }

    public func delete(force: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.delete(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.DeleteAccountIdDispatchNamespaceScriptNameQuery(force: force)
        )
    }

    public func assetsUploadSession(manifest: [String: Cloudflare.WorkersManifestValue]) async throws(Cloudflare.Failure) -> Cloudflare.WorkersCreateAssetsUploadSessionResponse {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.assetsUploadSession(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.AssetsUploadSession(manifest: manifest)
        )
    }

    public func replaceJavascript(
        _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceJavascriptQuery,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascript {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.replaceJavascript(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            query,
            request
        )
    }

    public func replaceJavascriptScriptName(
        _ query: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Request.ReplaceJavascriptScriptNameQuery,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Reply.ReplaceJavascriptScriptName {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.replaceJavascriptScriptName(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            query,
            request
        )
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public struct Bindings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public var bindings: Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Bindings {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Bindings {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Bindings.Reply.List {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.bindings.list(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public struct Content: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dispatchNamespace: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script {
    public var content: Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Content {
        .init(contract: contract, accountId: accountId, dispatchNamespace: dispatchNamespace, scriptName: scriptName)
    }
}

extension Cloudflare.Path.Account.Workers.Dispatch.DispatchNamespace.Script.Content {
    public func get() async throws(Cloudflare.Failure) -> [Byte]? {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.content.get(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName).body
    }

    public func replace(
        metadata: Cloudflare.Encoded<CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace.Values.Metadata>,
        filesValue: [HTTP.Body.Multipart.File] = [],
        cfWorkerBodyPart: String? = nil,
        cfWorkerMainModulePart: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptResponseSingle {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.content.replace(
            accountId: self.accountId,
            dispatchNamespace: self.dispatchNamespace,
            scriptName: self.scriptName,
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.ReplaceHeaders(cfWorkerBodyPart: cfWorkerBodyPart, cfWorkerMainModulePart: cfWorkerMainModulePart),
            CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts.Content.Request.Replace(metadata: metadata, filesValue: filesValue)
        )
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]?> {
        try await self.contract.accounts.workers.dispatch.namespaces.scripts.content.get(accountId: self.accountId, dispatchNamespace: self.dispatchNamespace, scriptName: self.scriptName)
    }
}
