public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
import Cloudflare_Contracts_3
public import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag {
    public struct Rel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tagUuid: String
        package let relUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag {
    public func rel(_ relUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.Events.Tag.Rel {
        .init(contract: contract, accountId: accountId, tagUuid: tagUuid, relUuid: relUuid)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Events.Tag.Rel {
    public func update(datasetId: String, confidence: Int64? = nil, metadata: JSON? = nil, type: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigPatchGatewayLogReply {
        try await self.contract.accounts.cloudforceOne.events.tags.relationships.update(
            accountId: self.accountId,
            tagUuid: self.tagUuid,
            relUuid: self.relUuid,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.UpdateQuery(datasetId: datasetId),
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.Update(confidence: confidence, metadata: metadata, type: type)
        )
    }

    public func delete(datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteIndicatorRelationshipDeleteReply {
        try await self.contract.accounts.cloudforceOne.events.tags.relationships.delete(
            accountId: self.accountId,
            tagUuid: self.tagUuid,
            relUuid: self.relUuid,
            CloudflareContracts3.Accounts.CloudforceOne.Events.Tags.Relationships.Request.DeleteQuery(datasetId: datasetId)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Requests: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public var requests: Cloudflare.Path.Account.CloudforceOne.Requests { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public func create(
        page: Int64,
        perPage: Int64,
        completedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        completedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestType: String? = nil,
        sortBy: String? = nil,
        sortOrder: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.SortOrder? = nil,
        status: CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Reply.Create {
        try await self.contract.accounts.cloudforceOne.requests.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Request.Create(
                page: page,
                perPage: perPage,
                completedAfter: completedAfter,
                completedBefore: completedBefore,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                requestType: requestType,
                sortBy: sortBy,
                sortOrder: sortOrder,
                status: status
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public struct Constants: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public var constants: Cloudflare.Path.Account.CloudforceOne.Requests.Constants { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Constants {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Constants.Reply.Get {
        try await self.contract.accounts.cloudforceOne.requests.constants.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public struct New: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public var new: Cloudflare.Path.Account.CloudforceOne.Requests.New { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.New {
    public func create(
        content: String? = nil,
        priority: String? = nil,
        requestType: String? = nil,
        summary: String? = nil,
        tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request.Create.Tlp? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Reply.Create {
        try await self.contract.accounts.cloudforceOne.requests.new.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.New.Request.Create(content: content, priority: priority, requestType: requestType, summary: summary, tlp: tlp)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public struct Priority: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public var priority: Cloudflare.Path.Account.CloudforceOne.Requests.Priority { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Priority {
    public func create(page: Int64, perPage: Int64) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Create {
        try await self.contract.accounts.cloudforceOne.requests.priority.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Create(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Priority {
    public struct New: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Priority {
    public var new: Cloudflare.Path.Account.CloudforceOne.Requests.Priority.New { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Priority.New {
    public func create(
        labels: [String],
        priority: Int64,
        requirement: String,
        tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request.Create.Tlp
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Reply.Create {
        try await self.contract.accounts.cloudforceOne.requests.priority.new.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.New.Request.Create(labels: labels, priority: priority, requirement: requirement, tlp: tlp)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Priority {
    public struct Quota: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Priority {
    public var quota: Cloudflare.Path.Account.CloudforceOne.Requests.Priority.Quota { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Priority.Quota {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Quota.Reply.Get {
        try await self.contract.accounts.cloudforceOne.requests.priority.quota.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public struct Quota: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public var quota: Cloudflare.Path.Account.CloudforceOne.Requests.Quota { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Quota {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Quota.Reply.Get {
        try await self.contract.accounts.cloudforceOne.requests.quota.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public struct Types: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public var types: Cloudflare.Path.Account.CloudforceOne.Requests.Types { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.Types {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Types.Reply.List {
        try await self.contract.accounts.cloudforceOne.requests.types.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public struct PriorityStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let priorityId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests {
    public func priority(_ priorityId: String) -> Cloudflare.Path.Account.CloudforceOne.Requests.PriorityStep { .init(contract: contract, accountId: accountId, priorityId: priorityId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Requests.PriorityStep {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Get {
        try await self.contract.accounts.cloudforceOne.requests.priority.get(accountId: self.accountId, priorityId: self.priorityId)
    }

    public func replace(
        labels: [String],
        priority: Int64,
        requirement: String,
        tlp: CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Replace.Tlp
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Reply.Replace {
        try await self.contract.accounts.cloudforceOne.requests.priority.replace(
            accountId: self.accountId,
            priorityId: self.priorityId,
            CloudflareContracts47.Accounts.CloudforceOne.Requests.Priority.Request.Replace(labels: labels, priority: priority, requirement: requirement, tlp: tlp)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRequestsApiResponseCommon {
        try await self.contract.accounts.cloudforceOne.requests.priority.delete(accountId: self.accountId, priorityId: self.priorityId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public var rules: Cloudflare.Path.Account.CloudforceOne.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public func list(
        namespace: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Namespace? = nil,
        path: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Path? = nil,
        recursive: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Recursive? = nil,
        search: String? = nil,
        isPublic: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.IsPublic? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRulesPreviewListResponse {
        try await self.contract.accounts.cloudforceOne.rules.list(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery(
                namespace: namespace,
                path: path,
                recursive: recursive,
                search: search,
                isPublic: isPublic,
                limit: limit,
                offset: offset
            )
        )
    }

    public func create(
        content: String,
        name: String,
        path: String,
        actions: [Cloudflare.CloudforceOneRuleAction]? = nil,
        commitMessage: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        isPublic: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        namespaces: [String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.CreateReply {
        try await self.contract.accounts.cloudforceOne.rules.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.Create(
                content: content,
                name: name,
                path: path,
                actions: actions,
                commitMessage: commitMessage,
                description: description,
                enabled: enabled,
                isPublic: isPublic,
                meta: meta,
                namespaces: namespaces
            )
        ).body
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneDeleteAllResponse { try await self.contract.accounts.cloudforceOne.rules.delete(accountId: self.accountId) }

    public func createReply(
        content: String,
        name: String,
        path: String,
        actions: [Cloudflare.CloudforceOneRuleAction]? = nil,
        commitMessage: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        isPublic: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        namespaces: [String]? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.CreateReply> {
        try await self.contract.accounts.cloudforceOne.rules.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.Create(
                content: content,
                name: name,
                path: path,
                actions: actions,
                commitMessage: commitMessage,
                description: description,
                enabled: enabled,
                isPublic: isPublic,
                meta: meta,
                namespaces: namespaces
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Approvals: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public var approvals: Cloudflare.Path.Account.CloudforceOne.Rules.Approvals { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Approvals {
    public func list(
        status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status? = nil,
        latestOnly: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.LatestOnly? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        reviewerScope: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.ReviewerScope? = nil,
        changeType: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.ChangeType? = nil,
        ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRuleApprovalsListResponse {
        try await self.contract.accounts.cloudforceOne.rules.approvals.list(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery(
                status: status,
                latestOnly: latestOnly,
                limit: limit,
                offset: offset,
                reviewerScope: reviewerScope,
                changeType: changeType,
                ruleId: ruleId
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Exemptions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public var exemptions: Cloudflare.Path.Account.CloudforceOne.Rules.Exemptions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Exemptions {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneAccountExemptions { try await self.contract.accounts.cloudforceOne.rules.exemptions.get(accountId: self.accountId) }

    public func create(namespace: [String]? = nil, tagMatch: [String]? = nil, workerName: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneAccountExemptions {
        try await self.contract.accounts.cloudforceOne.rules.exemptions.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Create(namespace: namespace, tagMatch: tagMatch, workerName: workerName)
        )
    }

    public func replace(
        namespace: [Cloudflare.CloudforceOneExemptionUpdateEntry]? = nil,
        tagMatch: [Cloudflare.CloudforceOneExemptionUpdateEntry]? = nil,
        workerName: [Cloudflare.CloudforceOneExemptionUpdateEntry]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneAccountExemptions {
        try await self.contract.accounts.cloudforceOne.rules.exemptions.replace(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Replace(namespace: namespace, tagMatch: tagMatch, workerName: workerName)
        )
    }

    public func delete(namespace: [String]? = nil, tagMatch: [String]? = nil, workerName: [String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneAccountExemptions {
        try await self.contract.accounts.cloudforceOne.rules.exemptions.delete(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Delete(namespace: namespace, tagMatch: tagMatch, workerName: workerName)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Managed: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public var managed: Cloudflare.Path.Account.CloudforceOne.Rules.Managed { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Managed {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply.Get {
        try await self.contract.accounts.cloudforceOne.rules.managed.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public var search: Cloudflare.Path.Account.CloudforceOne.Rules.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Search {
    public func list(
        query: String,
        namespace: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Namespace? = nil,
        path: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Path? = nil,
        recursive: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Recursive? = nil,
        search: String? = nil,
        isPublic: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.IsPublic? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        mode: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Mode? = nil,
        language: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Language? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRulesSearchResponse {
        try await self.contract.accounts.cloudforceOne.rules.search.list(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery(
                query: query,
                namespace: namespace,
                path: path,
                recursive: recursive,
                search: search,
                isPublic: isPublic,
                limit: limit,
                offset: offset,
                mode: mode,
                language: language
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Stats: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public var stats: Cloudflare.Path.Account.CloudforceOne.Rules.Stats { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Stats {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneStatsResponse { try await self.contract.accounts.cloudforceOne.rules.stats.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Structured: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public var structured: Cloudflare.Path.Account.CloudforceOne.Rules.Structured { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public func list(limit: Int64? = nil, offset: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneEmailRulesListResponse {
        try await self.contract.accounts.cloudforceOne.rules.structured.list(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.ListQuery(limit: limit, offset: offset, search: search)
        )
    }

    public func create(
        condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
        name: String,
        description: String? = nil,
        enabled: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create.Status? = nil,
        strings: [Cloudflare.Strings]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.CreateReply {
        try await self.contract.accounts.cloudforceOne.rules.structured.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create(
                condition: condition,
                name: name,
                description: description,
                enabled: enabled,
                meta: meta,
                status: status,
                strings: strings
            )
        ).body
    }

    public func createReply(
        condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
        name: String,
        description: String? = nil,
        enabled: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create.Status? = nil,
        strings: [Cloudflare.Strings]? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.CreateReply> {
        try await self.contract.accounts.cloudforceOne.rules.structured.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create(
                condition: condition,
                name: name,
                description: description,
                enabled: enabled,
                meta: meta,
                status: status,
                strings: strings
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public struct Approvals: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public var approvals: Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Approvals { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public var schema: Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Schema { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Schema {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema.Reply.Get {
        try await self.contract.accounts.cloudforceOne.rules.structured.schema.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public var validate: Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Validate {
    public func create(
        condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
        name: String,
        description: String? = nil,
        enabled: Bool? = nil,
        existingRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request.Create.Status? = nil,
        strings: [Cloudflare.Strings]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneEmailRuleValidationResponse {
        try await self.contract.accounts.cloudforceOne.rules.structured.validate.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate.Request.Create(
                condition: condition,
                name: name,
                description: description,
                enabled: enabled,
                existingRuleId: existingRuleId,
                meta: meta,
                status: status,
                strings: strings
            )
        )
    }
}
