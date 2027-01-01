public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_26
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Registrar.Domain.Contacts {
    public struct UpdateStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.Registrar.Domain.Contacts {
    public var updateStatus: Cloudflare.Path.Account.Registrar.Domain.Contacts.UpdateStatus { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.Registrar.Domain.Contacts.UpdateStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.contacts.updateStatus.get(accountId: self.accountId, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public struct RegistrationStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public var registrationStatus: Cloudflare.Path.Account.Registrar.Domain.RegistrationStatus { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.Registrar.Domain.RegistrationStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.registrationStatus.get(accountId: self.accountId, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public struct TransferInStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public var transferInStatus: Cloudflare.Path.Account.Registrar.Domain.TransferInStatus { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.Registrar.Domain.TransferInStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.transferInStatus.get(accountId: self.accountId, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public struct UpdateStatus: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainName: String
    }
}

extension Cloudflare.Path.Account.Registrar.Domain {
    public var updateStatus: Cloudflare.Path.Account.Registrar.Domain.UpdateStatus { .init(contract: contract, accountId: accountId, domainName: domainName) }
}

extension Cloudflare.Path.Account.Registrar.Domain.UpdateStatus {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle {
        try await self.contract.accounts.registrar.registrations.updateStatus.get(accountId: self.accountId, domainName: self.domainName)
    }
}

extension Cloudflare.Path.Account {
    public struct Reporting: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var reporting: Cloudflare.Path.Account.Reporting { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Reporting {
    public struct Industry: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Reporting {
    public var industry: Cloudflare.Path.Account.Reporting.Industry { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Reporting.Industry {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Reporting.Industry.Reply.Get {
        try await self.contract.accounts.reporting.industry.get(accountId: self.accountId)
    }

    public func update(
        industry: CloudflareContracts26.Accounts.Reporting.Industry.Request.Update.Industry
    ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Reporting.Industry.Reply.Update {
        try await self.contract.accounts.reporting.industry.update(accountId: self.accountId, CloudflareContracts26.Accounts.Reporting.Industry.Request.Update(industry: industry))
    }
}

extension Cloudflare.Path.Account.Reporting {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Reporting {
    public var policies: Cloudflare.Path.Account.Reporting.Policies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Reporting.Policies {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ReportsPoliciesListResponse { try await self.contract.accounts.reporting.policies.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Reporting {
    public struct Reports: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Reporting {
    public var reports: Cloudflare.Path.Account.Reporting.Reports { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Reporting.Reports {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ReportsReportsListResponse { try await self.contract.accounts.reporting.reports.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Reporting {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Reporting {
    public func policy(_ policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Reporting.Policy { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Reporting.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ReportsPolicySingleResponse {
        try await self.contract.accounts.reporting.policies.get(accountId: self.accountId, policyId: self.policyId)
    }
}

extension Cloudflare.Path.Account.Reporting {
    public struct Report: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Reporting {
    public func report(_ reportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Reporting.Report { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.Reporting.Report {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ReportsReportSingleResponse {
        try await self.contract.accounts.reporting.reports.get(accountId: self.accountId, reportId: self.reportId)
    }
}

extension Cloudflare.Path.Account {
    public struct RequestTracer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var requestTracer: Cloudflare.Path.Account.RequestTracer { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.RequestTracer {
    public struct Trace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.RequestTracer {
    public var trace: Cloudflare.Path.Account.RequestTracer.Trace { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.RequestTracer.Trace {
    public func create(
        method: String,
        url: String,
        body: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Body? = nil,
        context: CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create.Context? = nil,
        cookies: [String: String]? = nil,
        headers: [String: String]? = nil,
        protocol: String? = nil,
        skipResponse: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.RequestTracer.Trace.Reply.Create {
        try await self.contract.accounts.requestTracer.trace.create(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.RequestTracer.Trace.Request.Create(
                method: method,
                url: url,
                body: body,
                context: context,
                cookies: cookies,
                headers: headers,
                protocol: `protocol`,
                skipResponse: skipResponse
            )
        )
    }
}

extension Cloudflare.Path.Account {
    public struct ResourceLibrary: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var resourceLibrary: Cloudflare.Path.Account.ResourceLibrary { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ResourceLibrary {
    public struct Applications: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ResourceLibrary {
    public var applications: Cloudflare.Path.Account.ResourceLibrary.Applications { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ResourceLibrary.Applications {
    public func list(
        filter: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        cursor: String? = nil,
        orderBy: String? = nil,
        search: String? = nil,
        lookup: String? = nil,
        fields: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationsResponse {
        try await self.contract.accounts.resourceLibrary.applications.list(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.ListQuery(
                filter: filter,
                limit: limit,
                offset: offset,
                cursor: cursor,
                orderBy: orderBy,
                search: search,
                lookup: lookup,
                fields: fields
            )
        )
    }

    public func create(
        categoryId: Int64,
        humanId: String,
        name: String,
        hostnames: [String]? = nil,
        ipSubnets: [String]? = nil,
        portProtocols: [String]? = nil,
        supportDomains: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationResponse {
        try await self.contract.accounts.resourceLibrary.applications.create(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.Create(
                categoryId: categoryId,
                humanId: humanId,
                name: name,
                hostnames: hostnames,
                ipSubnets: ipSubnets,
                portProtocols: portProtocols,
                supportDomains: supportDomains
            )
        )
    }
}

extension Cloudflare.Path.Account.ResourceLibrary.Applications {
    public struct Lookup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ResourceLibrary.Applications {
    public var lookup: Cloudflare.Path.Account.ResourceLibrary.Applications.Lookup { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ResourceLibrary.Applications.Lookup {
    public func create(lookup: String, filter: String? = nil, limit: Int64? = nil, fields: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationsResponse {
        try await self.contract.accounts.resourceLibrary.applications.lookup.create(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Request.CreateQuery(filter: filter, limit: limit, fields: fields),
            CloudflareContracts26.Accounts.ResourceLibrary.Applications.Lookup.Request.Create(lookup: lookup)
        )
    }
}

extension Cloudflare.Path.Account.ResourceLibrary {
    public struct Categories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ResourceLibrary {
    public var categories: Cloudflare.Path.Account.ResourceLibrary.Categories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ResourceLibrary.Categories {
    public func list(limit: Int64? = nil, offset: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetCategoriesResponse {
        try await self.contract.accounts.resourceLibrary.categories.list(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.ResourceLibrary.Categories.Request.ListQuery(limit: limit, offset: offset, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.ResourceLibrary {
    public struct Application: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Int64
    }
}

extension Cloudflare.Path.Account.ResourceLibrary {
    public func application(_ id: Int64) -> Cloudflare.Path.Account.ResourceLibrary.Application { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.ResourceLibrary.Application {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationResponse {
        try await self.contract.accounts.resourceLibrary.applications.get(accountId: self.accountId, id: self.id)
    }

    public func update(
        hostnames: [String]? = nil,
        ipSubnets: [String]? = nil,
        portProtocols: [String]? = nil,
        supportDomains: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetApplicationResponse {
        try await self.contract.accounts.resourceLibrary.applications.update(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts26.Accounts.ResourceLibrary.Applications.Request.Update(hostnames: hostnames, ipSubnets: ipSubnets, portProtocols: portProtocols, supportDomains: supportDomains)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaDeleteApplicationResponse {
        try await self.contract.accounts.resourceLibrary.applications.delete(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.ResourceLibrary.Application {
    public struct References: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Int64
    }
}

extension Cloudflare.Path.Account.ResourceLibrary.Application {
    public var references: Cloudflare.Path.Account.ResourceLibrary.Application.References { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.ResourceLibrary.Application.References {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaApplicationReferencesResponse {
        try await self.contract.accounts.resourceLibrary.applications.references.list(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.ResourceLibrary {
    public struct Category: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Int64
    }
}

extension Cloudflare.Path.Account.ResourceLibrary {
    public func category(_ id: Int64) -> Cloudflare.Path.Account.ResourceLibrary.Category { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.ResourceLibrary.Category {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AlexandriaGetCategoryResponse {
        try await self.contract.accounts.resourceLibrary.categories.get(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account {
    public struct Roles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var roles: Cloudflare.Path.Account.Roles { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Roles {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionRoleResponse {
        try await self.contract.accounts.roles.list(accountId: self.accountId, CloudflareContracts26.Accounts.Roles.Request.ListQuery(page: page, perPage: perPage))
    }
}

extension Cloudflare.Path.Account {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var rules: Cloudflare.Path.Account.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rules {
    public struct Lists: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rules {
    public var lists: Cloudflare.Path.Account.Rules.Lists { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rules.Lists {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ListsListsResponseCollection { try await self.contract.accounts.rules.lists.list(accountId: self.accountId) }

    public func create(
        kind: CloudflareContracts26.Accounts.Rules.Lists.Request.Create.Kind,
        name: String,
        description: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ListsListResponseCollection {
        try await self.contract.accounts.rules.lists.create(accountId: self.accountId, CloudflareContracts26.Accounts.Rules.Lists.Request.Create(kind: kind, name: name, description: description))
    }
}

extension Cloudflare.Path.Account.Rules.Lists {
    public struct BulkOperations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rules.Lists {
    public var bulkOperations: Cloudflare.Path.Account.Rules.Lists.BulkOperations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rules.Lists {
    public struct Operation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let operationId: String
    }
}

extension Cloudflare.Path.Account.Rules.Lists {
    public func operation(_ operationId: String) -> Cloudflare.Path.Account.Rules.Lists.Operation { .init(contract: contract, accountId: accountId, operationId: operationId) }
}

extension Cloudflare.Path.Account.Rules.Lists.Operation {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ListsBulkOperationResponseSingle {
        try await self.contract.accounts.rules.lists.bulkOperations.get(accountId: self.accountId, operationId: self.operationId)
    }
}

extension Cloudflare.Path.Account.Rules {
    public struct List: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let listId: String
    }
}

extension Cloudflare.Path.Account.Rules {
    public func list(_ listId: String) -> Cloudflare.Path.Account.Rules.List { .init(contract: contract, accountId: accountId, listId: listId) }
}

extension Cloudflare.Path.Account.Rules.List {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ListsListResponseCollection { try await self.contract.accounts.rules.lists.get(accountId: self.accountId, listId: self.listId) }

    public func replace(description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ListsListResponseCollection {
        try await self.contract.accounts.rules.lists.replace(accountId: self.accountId, listId: self.listId, CloudflareContracts26.Accounts.Rules.Lists.Request.Replace(description: description))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ListsListDeleteResponseCollection {
        try await self.contract.accounts.rules.lists.delete(accountId: self.accountId, listId: self.listId)
    }
}

extension Cloudflare.Path.Account.Rules.List {
    public struct Items: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let listId: String
    }
}

extension Cloudflare.Path.Account.Rules.List {
    public var items: Cloudflare.Path.Account.Rules.List.Items { .init(contract: contract, accountId: accountId, listId: listId) }
}

extension Cloudflare.Path.Account.Rules.List.Items {
    public func list(cursor: String? = nil, perPage: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ListsItemsListResponseCollection {
        try await self.contract.accounts.rules.lists.items.list(
            accountId: self.accountId,
            listId: self.listId,
            CloudflareContracts26.Accounts.Rules.Lists.Items.Request.ListQuery(cursor: cursor, perPage: perPage, search: search)
        )
    }

    public func create(_ request: [CloudflareContracts26.Accounts.Rules.Lists.Items.Request.CreateBody]) async throws(Cloudflare.Failure) -> Cloudflare.ListsListsAsyncResponse {
        try await self.contract.accounts.rules.lists.items.create(accountId: self.accountId, listId: self.listId, request)
    }

    public func replace(_ request: [CloudflareContracts26.Accounts.Rules.Lists.Items.Request.ReplaceBody]) async throws(Cloudflare.Failure) -> Cloudflare.ListsListsAsyncResponse {
        try await self.contract.accounts.rules.lists.items.replace(accountId: self.accountId, listId: self.listId, request)
    }

    public func delete(items: [CloudflareContracts26.Accounts.Rules.Lists.Items.Request.Delete.Items]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ListsListsAsyncResponse {
        try await self.contract.accounts.rules.lists.items.delete(accountId: self.accountId, listId: self.listId, CloudflareContracts26.Accounts.Rules.Lists.Items.Request.Delete(items: items))
    }
}

extension Cloudflare.Path.Account.Rules.List {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let listId: String
        package let itemId: String
    }
}

extension Cloudflare.Path.Account.Rules.List {
    public func item(_ itemId: String) -> Cloudflare.Path.Account.Rules.List.Item { .init(contract: contract, accountId: accountId, listId: listId, itemId: itemId) }
}

extension Cloudflare.Path.Account.Rules.List.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ListsItemResponseSingle {
        try await self.contract.accounts.rules.lists.items.get(accountId: self.accountId, listId: self.listId, itemId: self.itemId)
    }
}

extension Cloudflare.Path.Account {
    public struct Rulesets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var rulesets: Cloudflare.Path.Account.Rulesets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Rulesets {
    public func list(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Reply.List {
        try await self.contract.accounts.rulesets.list(accountId: self.accountId, CloudflareContracts26.Accounts.Rulesets.Request.ListQuery(cursor: cursor, perPage: perPage))
    }

    public func create(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        name: String,
        version: String,
        kind: CloudflareContracts26.Accounts.Rulesets.Request.Create.Kind,
        phase: CloudflareContracts26.Accounts.Rulesets.Request.Create.Phase,
        dryRun: Bool? = nil,
        description: String? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Reply.Create {
        try await self.contract.accounts.rulesets.create(
            accountId: self.accountId,
            CloudflareContracts26.Accounts.Rulesets.Request.CreateQuery(dryRun: dryRun),
            CloudflareContracts26.Accounts.Rulesets.Request.Create(id: id, lastUpdated: lastUpdated, name: name, version: version, kind: kind, phase: phase, description: description, rules: rules)
        )
    }
}

extension Cloudflare.Path.Account.Rulesets {
    public struct Phases: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Rulesets {
    public var phases: Cloudflare.Path.Account.Rulesets.Phases { .init(contract: contract, accountId: accountId) }
}
