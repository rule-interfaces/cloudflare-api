public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_17
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Coder
public import Form
public import Form_IETF_RFC_4122
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Cws {
    public struct PolicySet: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func policySet(_ policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.PolicySet {
        .init(contract: contract, accountId: accountId, policySetId: policySetId)
    }
}

extension Cloudflare.Path.Account.Cws.PolicySet {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicySet {
        try await self.contract.accounts.cws.policySets.get(accountId: self.accountId, policySetId: self.policySetId)
    }

    public func replace(
        name: String,
        description: String? = nil,
        excludeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        policies: [Cloudflare.CwsPolicySetPolicyInput]? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicySet {
        try await self.contract.accounts.cws.policySets.replace(
            accountId: self.accountId,
            policySetId: self.policySetId,
            CloudflareContracts17.Accounts.Cws.PolicySets.Request.Replace(
                name: name,
                description: description,
                excludeWorkloadIds: excludeWorkloadIds,
                includeWorkloadIds: includeWorkloadIds,
                policies: policies,
                tags: tags
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.policySets.delete(accountId: self.accountId, policySetId: self.policySetId)
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct RegoMetadataStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let regoMetadataId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func regoMetadata(_ regoMetadataId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.RegoMetadataStep {
        .init(contract: contract, accountId: accountId, regoMetadataId: regoMetadataId)
    }
}

extension Cloudflare.Path.Account.Cws.RegoMetadataStep {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoMetadata {
        try await self.contract.accounts.cws.regoMetadata.get(accountId: self.accountId, regoMetadataId: self.regoMetadataId)
    }

    public func replace(
        data: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Replace.Data,
        importPath: String,
        name: String
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoMetadata {
        try await self.contract.accounts.cws.regoMetadata.replace(
            accountId: self.accountId,
            regoMetadataId: self.regoMetadataId,
            CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Replace(data: data, importPath: importPath, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.regoMetadata.delete(accountId: self.accountId, regoMetadataId: self.regoMetadataId)
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct RegoModule: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let regoModuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func regoModule(_ regoModuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.RegoModule {
        .init(contract: contract, accountId: accountId, regoModuleId: regoModuleId)
    }
}

extension Cloudflare.Path.Account.Cws.RegoModule {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoModule {
        try await self.contract.accounts.cws.regoModules.get(accountId: self.accountId, regoModuleId: self.regoModuleId)
    }

    public func replace(name: String, regoSource: String) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoModule {
        try await self.contract.accounts.cws.regoModules.replace(
            accountId: self.accountId,
            regoModuleId: self.regoModuleId,
            CloudflareContracts17.Accounts.Cws.RegoModules.Request.Replace(name: name, regoSource: regoSource)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.regoModules.delete(accountId: self.accountId, regoModuleId: self.regoModuleId)
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct Structure: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func structure(_ structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.Structure {
        .init(contract: contract, accountId: accountId, structureId: structureId)
    }
}

extension Cloudflare.Path.Account.Cws.Structure {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructure {
        try await self.contract.accounts.cws.tenantStructures.get(accountId: self.accountId, structureId: self.structureId)
    }

    public func replace(
        application: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Replace.Application,
        name: String,
        importPath: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructure {
        try await self.contract.accounts.cws.tenantStructures.replace(
            accountId: self.accountId,
            structureId: self.structureId,
            CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Replace(application: application, name: name, importPath: importPath)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.tenantStructures.delete(accountId: self.accountId, structureId: self.structureId)
    }
}

extension Cloudflare.Path.Account.Cws.Structure {
    public struct Nodes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws.Structure {
    public var nodes: Cloudflare.Path.Account.Cws.Structure.Nodes { .init(contract: contract, accountId: accountId, structureId: structureId) }
}

extension Cloudflare.Path.Account.Cws.Structure.Nodes {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery.Direction? = nil,
        nodeKind: String? = nil,
        nativeId: String? = nil,
        name: String? = nil,
        parent: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseTenantStructureNode {
        try await self.contract.accounts.cws.tenantStructures.nodes.list(
            accountId: self.accountId,
            structureId: self.structureId,
            CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.ListQuery(
                cursor: cursor,
                perPage: perPage,
                order: order,
                direction: direction,
                nodeKind: nodeKind,
                nativeId: nativeId,
                name: name,
                parent: parent
            )
        )
    }

    public func create(nativeId: String, nodeKind: String, name: String? = nil, parent: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructureNode {
        try await self.contract.accounts.cws.tenantStructures.nodes.create(
            accountId: self.accountId,
            structureId: self.structureId,
            CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.Create(nativeId: nativeId, nodeKind: nodeKind, name: name, parent: parent)
        )
    }
}

extension Cloudflare.Path.Account.Cws.Structure.Nodes {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws.Structure.Nodes {
    public var batch: Cloudflare.Path.Account.Cws.Structure.Nodes.Batch { .init(contract: contract, accountId: accountId, structureId: structureId) }
}

extension Cloudflare.Path.Account.Cws.Structure.Nodes.Batch {
    public func create(
        creates: [Cloudflare.CwsTenantNodeBody],
        deletes: [Cloudflare.CwsTenantNodeBatchDelete],
        updates: [Cloudflare.CwsTenantNodeBatchUpdate]
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantNodeBatchResult {
        try await self.contract.accounts.cws.tenantStructures.nodes.batch.create(
            accountId: self.accountId,
            structureId: self.structureId,
            CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Batch.Request.Create(creates: creates, deletes: deletes, updates: updates)
        )
    }
}

extension Cloudflare.Path.Account.Cws.Structure {
    public struct Node: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let structureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let nodeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws.Structure {
    public func node(_ nodeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.Structure.Node {
        .init(contract: contract, accountId: accountId, structureId: structureId, nodeId: nodeId)
    }
}

extension Cloudflare.Path.Account.Cws.Structure.Node {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructureNode {
        try await self.contract.accounts.cws.tenantStructures.nodes.get(accountId: self.accountId, structureId: self.structureId, nodeId: self.nodeId)
    }

    public func replace(nativeId: String, nodeKind: String, name: String? = nil, parent: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructureNode {
        try await self.contract.accounts.cws.tenantStructures.nodes.replace(
            accountId: self.accountId,
            structureId: self.structureId,
            nodeId: self.nodeId,
            CloudflareContracts17.Accounts.Cws.TenantStructures.Nodes.Request.Replace(nativeId: nativeId, nodeKind: nodeKind, name: name, parent: parent)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.tenantStructures.nodes.delete(accountId: self.accountId, structureId: self.structureId, nodeId: self.nodeId)
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct Workload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workloadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func workload(_ workloadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.Workload { .init(contract: contract, accountId: accountId, workloadId: workloadId) }
}

extension Cloudflare.Path.Account.Cws.Workload {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseWorkload { try await self.contract.accounts.cws.workloads.get(accountId: self.accountId, workloadId: self.workloadId) }

    public func replace(filter: String, name: String, description: String? = nil, tags: [String: String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseWorkload {
        try await self.contract.accounts.cws.workloads.replace(
            accountId: self.accountId,
            workloadId: self.workloadId,
            CloudflareContracts17.Accounts.Cws.Workloads.Request.Replace(filter: filter, name: name, description: description, tags: tags)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.workloads.delete(accountId: self.accountId, workloadId: self.workloadId)
    }
}

extension Cloudflare.Path.Account {
    public struct D1: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var d1: Cloudflare.Path.Account.D1 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.D1 {
    public struct Database: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.D1 {
    public var database: Cloudflare.Path.Account.D1.Database { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.D1.Database {
    public func list(
        name: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        fields: Cloudflare.Joined<CloudflareContracts17.Accounts.D1.Database.Request.ListQuery.FieldsValue>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.List {
        try await self.contract.accounts.d1.database.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.D1.Database.Request.ListQuery(name: name, page: page, perPage: perPage, fields: fields)
        )
    }

    public func create(
        name: String,
        jurisdiction: CloudflareContracts17.Accounts.D1.Database.Request.Create.Jurisdiction? = nil,
        primaryLocationHint: CloudflareContracts17.Accounts.D1.Database.Request.Create.PrimaryLocationHint? = nil,
        readReplication: Cloudflare.D1ReadReplicationDetailsForRequest? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Create {
        try await self.contract.accounts.d1.database.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.D1.Database.Request.Create(name: name, jurisdiction: jurisdiction, primaryLocationHint: primaryLocationHint, readReplication: readReplication)
        )
    }
}

extension Cloudflare.Path.Account.D1 {
    public struct Insights: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.D1 {
    public var insights: Cloudflare.Path.Account.D1.Insights { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.D1.Insights {
    public struct Databases: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.D1.Insights {
    public var databases: Cloudflare.Path.Account.D1.Insights.Databases { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.D1.Insights.Databases {
    public func list(
        orderBy: CloudflareContracts17.Accounts.D1.Insights.Databases.Request.ListQuery.OrderBy? = nil,
        databaseName: String? = nil,
        exact: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List {
        try await self.contract.accounts.d1.insights.databases.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.D1.Insights.Databases.Request.ListQuery(orderBy: orderBy, databaseName: databaseName, exact: exact, since: since, until: until, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.D1.Insights {
    public struct Queries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.D1.Insights {
    public var queries: Cloudflare.Path.Account.D1.Insights.Queries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.D1.Insights.Queries {
    public func list(
        orderBy: CloudflareContracts17.Accounts.D1.Insights.Queries.Request.ListQuery.OrderBy? = nil,
        databaseId: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List {
        try await self.contract.accounts.d1.insights.queries.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.D1.Insights.Queries.Request.ListQuery(orderBy: orderBy, databaseId: databaseId, since: since, until: until, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.D1.Insights {
    public struct Recommendations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.D1.Insights {
    public var recommendations: Cloudflare.Path.Account.D1.Insights.Recommendations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.D1.Insights.Recommendations {
    public func get(
        databaseId: Cloudflare.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get {
        try await self.contract.accounts.d1.insights.recommendations.get(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.D1.Insights.Recommendations.Request.GetQuery(databaseId: databaseId, limit: limit, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.D1.Insights {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.D1.Insights {
    public var settings: Cloudflare.Path.Account.D1.Insights.Settings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.D1.Insights.Settings {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.D1InsightsSettingsResponse { try await self.contract.accounts.d1.insights.settings.get(accountId: self.accountId) }

    public func replace(aiEnabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.D1InsightsSettingsResponse {
        try await self.contract.accounts.d1.insights.settings.replace(accountId: self.accountId, CloudflareContracts17.Accounts.D1.Insights.Settings.Request.Replace(aiEnabled: aiEnabled))
    }
}

extension Cloudflare.Path.Account.D1 {
    public struct DatabaseStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let databaseId: String
    }
}

extension Cloudflare.Path.Account.D1 {
    public func database(_ databaseId: String) -> Cloudflare.Path.Account.D1.DatabaseStep { .init(contract: contract, accountId: accountId, databaseId: databaseId) }
}

extension Cloudflare.Path.Account.D1.DatabaseStep {
    public func get(
        fields: Cloudflare.Joined<CloudflareContracts17.Accounts.D1.Database.Request.GetQuery.FieldsValue>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Get {
        try await self.contract.accounts.d1.database.get(accountId: self.accountId, databaseId: self.databaseId, CloudflareContracts17.Accounts.D1.Database.Request.GetQuery(fields: fields))
    }

    public func replace(readReplication: Cloudflare.D1ReadReplicationDetailsForRequest) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Replace {
        try await self.contract.accounts.d1.database.replace(
            accountId: self.accountId,
            databaseId: self.databaseId,
            CloudflareContracts17.Accounts.D1.Database.Request.Replace(readReplication: readReplication)
        )
    }

    public func update(readReplication: Cloudflare.D1ReadReplicationDetailsForRequest? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Update {
        try await self.contract.accounts.d1.database.update(
            accountId: self.accountId,
            databaseId: self.databaseId,
            CloudflareContracts17.Accounts.D1.Database.Request.Update(readReplication: readReplication)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Delete {
        try await self.contract.accounts.d1.database.delete(accountId: self.accountId, databaseId: self.databaseId)
    }

    public func export(
        currentBookmark: String? = nil,
        dumpOptions: CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.ExportReply {
        try await self.contract.accounts.d1.database.export(
            accountId: self.accountId,
            databaseId: self.databaseId,
            CloudflareContracts17.Accounts.D1.Database.Request.Export(currentBookmark: currentBookmark, dumpOptions: dumpOptions)
        ).body
    }

    public func `import`(_ request: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.ImportReply {
        try await self.contract.accounts.d1.database.`import`(accountId: self.accountId, databaseId: self.databaseId, request).body
    }

    public func query(_ request: Cloudflare.D1BatchQuery) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Query {
        try await self.contract.accounts.d1.database.query(accountId: self.accountId, databaseId: self.databaseId, request)
    }

    public func raw(_ request: Cloudflare.D1BatchQuery) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Raw {
        try await self.contract.accounts.d1.database.raw(accountId: self.accountId, databaseId: self.databaseId, request)
    }

    public func undelete(newName: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.Reply.Undelete {
        try await self.contract.accounts.d1.database.undelete(accountId: self.accountId, databaseId: self.databaseId, CloudflareContracts17.Accounts.D1.Database.Request.Undelete(newName: newName))
    }

    public func exportReply(
        currentBookmark: String? = nil,
        dumpOptions: CloudflareContracts17.Accounts.D1.Database.Request.Export.DumpOptions? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts17.Accounts.D1.Database.Reply.ExportReply> {
        try await self.contract.accounts.d1.database.export(
            accountId: self.accountId,
            databaseId: self.databaseId,
            CloudflareContracts17.Accounts.D1.Database.Request.Export(currentBookmark: currentBookmark, dumpOptions: dumpOptions)
        )
    }

    public func importReply(
        _ request: CloudflareContracts17.Accounts.D1.Database.Request.ImportBody
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts17.Accounts.D1.Database.Reply.ImportReply> {
        try await self.contract.accounts.d1.database.`import`(accountId: self.accountId, databaseId: self.databaseId, request)
    }
}

extension Cloudflare.Path.Account.D1.DatabaseStep {
    public struct TimeTravel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let databaseId: String
    }
}

extension Cloudflare.Path.Account.D1.DatabaseStep {
    public var timeTravel: Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel { .init(contract: contract, accountId: accountId, databaseId: databaseId) }
}

extension Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel {
    public struct Bookmark: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let databaseId: String
    }
}

extension Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel {
    public var bookmark: Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel.Bookmark { .init(contract: contract, accountId: accountId, databaseId: databaseId) }
}

extension Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel.Bookmark {
    public func get(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Reply.Get {
        try await self.contract.accounts.d1.database.timeTravel.bookmark.get(
            accountId: self.accountId,
            databaseId: self.databaseId,
            CloudflareContracts17.Accounts.D1.Database.TimeTravel.Bookmark.Request.GetQuery(timestamp: timestamp)
        )
    }
}
