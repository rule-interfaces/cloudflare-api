public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_24
public import Cloudflare_Contracts_25
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Pipelines.V1 {
    public struct Stream: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let streamId: String
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public func stream(_ streamId: String) -> Cloudflare.Path.Account.Pipelines.V1.Stream { .init(contract: contract, accountId: accountId, streamId: streamId) }
}

extension Cloudflare.Path.Account.Pipelines.V1.Stream {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply {
        try await self.contract.accounts.pipelines.v1.streams.get(accountId: self.accountId, streamId: self.streamId)
    }

    public func update(http: Cloudflare.Http? = nil, workerBinding: Cloudflare.WorkerBinding? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply {
        try await self.contract.accounts.pipelines.v1.streams.update(
            accountId: self.accountId,
            streamId: self.streamId,
            CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Update(http: http, workerBinding: workerBinding)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply {
        try await self.contract.accounts.pipelines.v1.streams.delete(accountId: self.accountId, streamId: self.streamId)
    }
}

extension Cloudflare.Path.Account {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var profile: Cloudflare.Path.Account.Profile { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Profile {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Profile.Reply.Get { try await self.contract.accounts.profile.get(accountId: self.accountId) }

    public func replace(
        businessAddress: String? = nil,
        businessEmail: String? = nil,
        businessName: String? = nil,
        businessPhone: String? = nil,
        externalMetadata: String? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.profile.replace(
            accountId: self.accountId,
            CloudflareContracts25.Accounts.Profile.Request.Replace(
                businessAddress: businessAddress,
                businessEmail: businessEmail,
                businessName: businessName,
                businessPhone: businessPhone,
                externalMetadata: externalMetadata
            )
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Queues: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var queues: Cloudflare.Path.Account.Queues { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Queues {
    public func list(page: Int64? = nil, perPage: Int64? = nil, name: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.List {
        try await self.contract.accounts.queues.list(accountId: self.accountId, CloudflareContracts25.Accounts.Queues.Request.ListQuery(page: page, perPage: perPage, name: name))
    }

    public func create(
        queueName: String,
        jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Create.Jurisdiction? = nil,
        settings: CloudflareContracts25.Accounts.Queues.Request.Create.Settings? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.Create {
        try await self.contract.accounts.queues.create(
            accountId: self.accountId,
            CloudflareContracts25.Accounts.Queues.Request.Create(queueName: queueName, jurisdiction: jurisdiction, settings: settings)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct R2Catalog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var r2Catalog: Cloudflare.Path.Account.R2Catalog { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.R2Catalog {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Reply.GetAccountId { try await self.contract.accounts.r2Catalog.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.R2Catalog {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2Catalog {
    public func callAsFunction(_ bucketName: String) -> Cloudflare.Path.Account.R2Catalog.Item { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Reply.GetAccountIdBucketName {
        try await self.contract.accounts.r2Catalog.get(accountId: self.accountId, bucketName: self.bucketName)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(force: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.r2Catalog.delete(accountId: self.accountId, bucketName: self.bucketName, CloudflareContracts25.Accounts.R2Catalog.Request.DeleteQuery(force: force))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func disable() async throws(Cloudflare.Failure) { try await self.contract.accounts.r2Catalog.disable(accountId: self.accountId, bucketName: self.bucketName) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func enable(
        credential: Cloudflare.R2DataCatalogCatalogCredentialRequest? = nil,
        jurisdiction: CloudflareContracts25.Accounts.R2Catalog.Request.Enable.Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Reply.Enable {
        try await self.contract.accounts.r2Catalog.enable(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2Catalog.Request.Enable(credential: credential, jurisdiction: jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    public struct Credential: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    public var credential: Cloudflare.Path.Account.R2Catalog.Item.Credential { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Credential {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(token: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Credential.Reply.CallAsFunction {
        try await self.contract.accounts.r2Catalog.credential(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2Catalog.Credential.RequestValues.CallAsFunction(token: token)
        )
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Credential {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Credential {
    public var status: Cloudflare.Path.Account.R2Catalog.Item.Credential.Status { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Credential.Status {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Credential.Status.Reply.Get {
        try await self.contract.accounts.r2Catalog.credential.status.get(accountId: self.accountId, bucketName: self.bucketName)
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    public struct MaintenanceConfigs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    public var maintenanceConfigs: Cloudflare.Path.Account.R2Catalog.Item.MaintenanceConfigs { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2Catalog.Item.MaintenanceConfigs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply.Get {
        try await self.contract.accounts.r2Catalog.maintenanceConfigs.get(accountId: self.accountId, bucketName: self.bucketName)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        compaction: Cloudflare.R2DataCatalogCompactionUpdateParams? = nil,
        snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Reply.Create {
        try await self.contract.accounts.r2Catalog.maintenanceConfigs.create(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2Catalog.MaintenanceConfigs.Request.Create(compaction: compaction, snapshotExpiration: snapshotExpiration)
        )
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    public struct Namespaces: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    public var namespaces: Cloudflare.Path.Account.R2Catalog.Item.Namespaces { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespaces {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        pageToken: String? = nil,
        pageSize: Int64? = nil,
        parent: String? = nil,
        returnUuids: Bool? = nil,
        returnDetails: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Reply.Get {
        try await self.contract.accounts.r2Catalog.namespaces.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2Catalog.Namespaces.Request.GetQuery(pageToken: pageToken, pageSize: pageSize, parent: parent, returnUuids: returnUuids, returnDetails: returnDetails)
        )
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    public struct Namespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item {
    public func namespace(_ namespace: String) -> Cloudflare.Path.Account.R2Catalog.Item.Namespace { .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace) }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace {
    public struct Tables: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace {
    public var tables: Cloudflare.Path.Account.R2Catalog.Item.Namespace.Tables { .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace) }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Tables {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        pageToken: String? = nil,
        pageSize: Int64? = nil,
        returnUuids: Bool? = nil,
        returnDetails: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceQuery {
        try await self.contract.accounts.r2Catalog.namespaces.tables.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Request.GetAccountIdBucketNameNamespaceQuery(
                pageToken: pageToken,
                pageSize: pageSize,
                returnUuids: returnUuids,
                returnDetails: returnDetails
            )
        )
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace {
    public struct Table: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
        package let tableName: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace {
    public func table(_ tableName: String) -> Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace, tableName: tableName)
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.Reply.GetAccountIdBucketNameNamespaceTableName {
        try await self.contract.accounts.r2Catalog.namespaces.tables.get(accountId: self.accountId, bucketName: self.bucketName, namespace: self.namespace, tableName: self.tableName)
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table {
    public struct MaintenanceConfigs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
        package let tableName: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table {
    public var maintenanceConfigs: Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table.MaintenanceConfigs {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace, tableName: tableName)
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table.MaintenanceConfigs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Get {
        try await self.contract.accounts.r2Catalog.namespaces.tables.maintenanceConfigs.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            tableName: self.tableName
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        compaction: Cloudflare.R2DataCatalogTableCompactionUpdateParams? = nil,
        snapshotExpiration: Cloudflare.R2DataCatalogSnapshotExpirationUpdateParams? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Create {
        try await self.contract.accounts.r2Catalog.namespaces.tables.maintenanceConfigs.create(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            tableName: self.tableName,
            CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Request.Create(compaction: compaction, snapshotExpiration: snapshotExpiration)
        )
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table {
    public struct MaintenanceRuns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
        package let tableName: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table {
    public var maintenanceRuns: Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table.MaintenanceRuns {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace, tableName: tableName)
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table.MaintenanceRuns {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Reply.Get {
        try await self.contract.accounts.r2Catalog.namespaces.tables.maintenanceRuns.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            tableName: self.tableName,
            CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceRuns.Request.GetQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table {
    public struct ConfigurationType: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let namespace: String
        package let tableName: String
        package let configurationType: String
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table {
    public func configurationType(_ configurationType: String) -> Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table.ConfigurationType {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, namespace: namespace, tableName: tableName, configurationType: configurationType)
    }
}

extension Cloudflare.Path.Account.R2Catalog.Item.Namespace.Table.ConfigurationType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func queue(
        requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Reply.Queue {
        try await self.contract.accounts.r2Catalog.namespaces.tables.maintenanceConfigs.queue(
            accountId: self.accountId,
            bucketName: self.bucketName,
            namespace: self.namespace,
            tableName: self.tableName,
            configurationType: self.configurationType,
            CloudflareContracts25.Accounts.R2Catalog.Namespaces.Tables.MaintenanceConfigs.Request.Queue(requestId: requestId)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct R2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var r2: Cloudflare.Path.Account.R2 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.R2 {
    public struct Buckets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.R2 {
    public var buckets: Cloudflare.Path.Account.R2.Buckets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.R2.Buckets {
    public func get(
        nameContains: String? = nil,
        startAfter: String? = nil,
        perPage: Int64? = nil,
        order: String? = nil,
        direction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQuery.Direction? = nil,
        cursor: String? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery {
        try await self.contract.accounts.r2.buckets.get(
            accountId: self.accountId,
            CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQuery(
                nameContains: nameContains,
                startAfter: startAfter,
                perPage: perPage,
                order: order,
                direction: direction,
                cursor: cursor
            ),
            CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func create(
        name: String,
        locationHint: CloudflareContracts25.Accounts.R2.Buckets.Request.Create.LocationHint? = nil,
        storageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.Create.StorageClass? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.Create {
        try await self.contract.accounts.r2.buckets.create(
            accountId: self.accountId,
            CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.Buckets.Request.Create(name: name, locationHint: locationHint, storageClass: storageClass)
        )
    }
}

extension Cloudflare.Path.Account.R2 {
    public struct Metrics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.R2 {
    public var metrics: Cloudflare.Path.Account.R2.Metrics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.R2.Metrics {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Metrics.Reply.Get { try await self.contract.accounts.r2.metrics.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.R2 {
    public struct TempAccessCredentials: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.R2 {
    public var tempAccessCredentials: Cloudflare.Path.Account.R2.TempAccessCredentials { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.R2.TempAccessCredentials {
    public func create(
        bucket: String,
        parentAccessKeyId: String,
        ttlSeconds: Int64,
        actions: [CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.Actions]? = nil,
        objects: [String]? = nil,
        permission: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.Permission? = nil,
        prefixes: [String]? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply.Create {
        try await self.contract.accounts.r2.tempAccessCredentials.create(
            accountId: self.accountId,
            CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create(
                bucket: bucket,
                parentAccessKeyId: parentAccessKeyId,
                ttlSeconds: ttlSeconds,
                actions: actions,
                objects: objects,
                permission: permission,
                prefixes: prefixes
            )
        )
    }
}

extension Cloudflare.Path.Account.R2 {
    public struct Bucket: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2 {
    public func bucket(_ bucketName: String) -> Cloudflare.Path.Account.R2.Bucket { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdBucketName {
        try await self.contract.accounts.r2.buckets.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func replace(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil,
        cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2StorageClass? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.Replace {
        try await self.contract.accounts.r2.buckets.replace(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders(cfR2Jurisdiction: cfR2Jurisdiction, cfR2StorageClass: cfR2StorageClass)
        )
    }

    public func update(
        cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2StorageClass,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.Update {
        try await self.contract.accounts.r2.buckets.update(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders(cfR2StorageClass: cfR2StorageClass, cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func delete(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) async throws(Cloudflare.Failure) -> Cloudflare.R2V4Response {
        try await self.contract.accounts.r2.buckets.delete(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }
}
