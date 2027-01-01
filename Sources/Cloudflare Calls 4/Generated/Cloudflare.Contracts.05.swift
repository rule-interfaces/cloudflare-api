public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_3
public import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public struct Approval: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public func approval(_ id: String) -> Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Approval { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Approval {
    public func replace(
        condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
        name: String,
        description: String? = nil,
        enabled: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Replace.Status? = nil,
        strings: [Cloudflare.Strings]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneEditApprovalResponse {
        try await self.contract.accounts.cloudforceOne.rules.structured.approvals.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ReplaceQuery(),
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Replace(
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

    public func resubmit(
        condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
        name: String,
        description: String? = nil,
        enabled: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Resubmit.Status? = nil,
        strings: [Cloudflare.Strings]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneResubmitApprovalResponse {
        try await self.contract.accounts.cloudforceOne.rules.structured.approvals.resubmit(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ResubmitQuery(),
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Resubmit(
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
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Item {
        .init(contract: contract, accountId: accountId, id: id)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Structured.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRulePreview {
        try await self.contract.accounts.cloudforceOne.rules.structured.get(accountId: self.accountId, id: self.id)
    }

    public func replace(
        condition: Cloudflare.CloudforceOneEmailRuleConditionGroup? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        name: String? = nil,
        status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace.Status? = nil,
        strings: [Cloudflare.Strings]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.ReplaceReply {
        try await self.contract.accounts.cloudforceOne.rules.structured.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace(
                condition: condition,
                description: description,
                enabled: enabled,
                meta: meta,
                name: name,
                status: status,
                strings: strings
            )
        ).body
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.DeleteReply {
        try await self.contract.accounts.cloudforceOne.rules.structured.delete(accountId: self.accountId, id: self.id).body
    }

    public func test(sampleJson: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.Test {
        try await self.contract.accounts.cloudforceOne.rules.structured.test(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Test(sampleJson: sampleJson)
        )
    }

    public func replaceReply(
        condition: Cloudflare.CloudforceOneEmailRuleConditionGroup? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
        name: String? = nil,
        status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace.Status? = nil,
        strings: [Cloudflare.Strings]? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.ReplaceReply> {
        try await self.contract.accounts.cloudforceOne.rules.structured.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace(
                condition: condition,
                description: description,
                enabled: enabled,
                meta: meta,
                name: name,
                status: status,
                strings: strings
            )
        )
    }

    public func deleteReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.DeleteReply> {
        try await self.contract.accounts.cloudforceOne.rules.structured.delete(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Tree: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public var tree: Cloudflare.Path.Account.CloudforceOne.Rules.Tree { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Tree {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneTreeResponse { try await self.contract.accounts.cloudforceOne.rules.tree.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public var validate: Cloudflare.Path.Account.CloudforceOne.Rules.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Validate {
    public func create(
        content: String,
        name: String,
        excludeRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        namespaces: [String]? = nil,
        path: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneValidationResponse {
        try await self.contract.accounts.cloudforceOne.rules.validate.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate.Request.Create(content: content, name: name, excludeRuleId: excludeRuleId, namespaces: namespaces, path: path)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public struct Approval: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules {
    public func approval(_ id: String) -> Cloudflare.Path.Account.CloudforceOne.Rules.Approval { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.CloudforceOne.Rules.Approval {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRuleApprovalDetailResponse {
        try await self.contract.accounts.cloudforceOne.rules.approvals.get(accountId: self.accountId, id: self.id)
    }

    public func cancel() async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneSuccessResponse {
        try await self.contract.accounts.cloudforceOne.rules.approvals.cancel(accountId: self.accountId, id: self.id)
    }

    public func resubmit(
        commitMessage: String? = nil,
        content: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        namespaces: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneResubmitApprovalResponse {
        try await self.contract.accounts.cloudforceOne.rules.approvals.resubmit(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.Resubmit(
                commitMessage: commitMessage,
                content: content,
                description: description,
                enabled: enabled,
                name: name,
                namespaces: namespaces
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct Scans: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public var scans: Cloudflare.Path.Account.CloudforceOne.Scans { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans {
    public var config: Cloudflare.Path.Account.CloudforceOne.Scans.Config { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans.Config {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.List {
        try await self.contract.accounts.cloudforceOne.scans.config.list(accountId: self.accountId)
    }

    public func create(ips: [String], frequency: Int64? = nil, ports: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Create {
        try await self.contract.accounts.cloudforceOne.scans.config.create(
            accountId: self.accountId,
            CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Request.Create(ips: ips, frequency: frequency, ports: ports)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans.Config {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let configId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans.Config {
    public func callAsFunction(_ configId: String) -> Cloudflare.Path.Account.CloudforceOne.Scans.Config.Item { .init(contract: contract, accountId: accountId, configId: configId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans.Config.Item {
    public func update(
        frequency: Int64? = nil,
        ips: [String]? = nil,
        ports: [String]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Update {
        try await self.contract.accounts.cloudforceOne.scans.config.update(
            accountId: self.accountId,
            configId: self.configId,
            CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Request.Update(frequency: frequency, ips: ips, ports: ports)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Scans.Config.Reply.Delete {
        try await self.contract.accounts.cloudforceOne.scans.config.delete(accountId: self.accountId, configId: self.configId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans {
    public struct Results: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans {
    public var results: Cloudflare.Path.Account.CloudforceOne.Scans.Results { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans.Results {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let configId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans.Results {
    public func callAsFunction(_ configId: String) -> Cloudflare.Path.Account.CloudforceOne.Scans.Results.Item { .init(contract: contract, accountId: accountId, configId: configId) }
}

extension Cloudflare.Path.Account.CloudforceOne.Scans.Results.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetGetBannersReply {
        try await self.contract.accounts.cloudforceOne.scans.results.get(accountId: self.accountId, configId: self.configId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne {
    public var v2: Cloudflare.Path.Account.CloudforceOne.V2 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct BrandProtection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public var brandProtection: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public var domain: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain {
    public struct Matches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain {
    public var matches: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Matches { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Matches {
    public func list(
        queryId: [String],
        offset: String? = nil,
        limit: String? = nil,
        includeDomainId: String? = nil,
        includeDismissed: String? = nil,
        domainSearch: String? = nil,
        quality: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.Quality? = nil,
        orderBy: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.OrderBy? = nil,
        order: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Reply.List {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.domain.matches.list(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.Request.ListQuery(
                queryId: queryId,
                offset: offset,
                limit: limit,
                includeDomainId: includeDomainId,
                includeDismissed: includeDismissed,
                domainSearch: domainSearch,
                quality: quality,
                orderBy: orderBy,
                order: order
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Matches {
    public struct BulkDismiss: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Matches {
    public var bulkDismiss: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss {
    public func create(
        action: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create.Action,
        matchIds: [Int64]? = nil,
        matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create.Matches]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.domain.matches.bulkDismiss.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create(action: action, matchIds: matchIds, matches: matches)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain {
    public struct Queries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain {
    public var queries: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Queries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Queries {
    public func get(
        id: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.domain.queries.get(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.GetQuery(id: id, page: page, perPage: perPage)
        )
    }

    public func create(
        stringMatches: [Cloudflare.StringMatches2],
        tag: String,
        maxTime: String? = nil,
        minTime: String? = nil,
        scan: Bool? = nil,
        scanMatches: Bool? = nil,
        searchLookback: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostInsertDomainQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.domain.queries.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.Create(
                stringMatches: stringMatches,
                tag: tag,
                maxTime: maxTime,
                minTime: minTime,
                scan: scan,
                scanMatches: scanMatches,
                searchLookback: searchLookback
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain {
    public struct Trial: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain {
    public var trial: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Trial { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Trial {
    public func create(brand: String) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.domain.trial.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Trial.Request.Create(brand: brand)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain {
    public func query(_ queryId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Query { .init(contract: contract, accountId: accountId, queryId: queryId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Domain.Query {
    public func update(
        stringMatches: [Cloudflare.StringMatches2],
        tag: String,
        maxTime: String? = nil,
        minTime: String? = nil,
        scan: Bool? = nil,
        scanMatches: Bool? = nil,
        searchLookback: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostInsertDomainQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.domain.queries.update(
            accountId: self.accountId,
            queryId: self.queryId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Queries.Request.Update(
                stringMatches: stringMatches,
                tag: tag,
                maxTime: maxTime,
                minTime: minTime,
                scan: scan,
                scanMatches: scanMatches,
                searchLookback: searchLookback
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.domain.queries.delete(accountId: self.accountId, queryId: self.queryId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct Letter: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public var letter: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter {
    public struct Generate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter {
    public var generate: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Generate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Generate {
    public func create(
        fields: Cloudflare.Fields2,
        templateId: String,
        createNotice: Bool? = nil,
        format: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.Format? = nil,
        noticeParams: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create.NoticeParams? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.letter.generate.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Generate.Request.Create(
                fields: fields,
                templateId: templateId,
                createNotice: createNotice,
                format: format,
                noticeParams: noticeParams
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter {
    public struct Templates: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter {
    public var templates: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Templates { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Templates {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Reply.GetAccountId {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.letter.templates.get(accountId: self.accountId)
    }

    public func create(body: String, category: String, name: String, description: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PostLetterTemplateCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.letter.templates.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Request.Create(body: body, category: category, name: name, description: description)
        )
    }
}
