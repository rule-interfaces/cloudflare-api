public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_3
public import Cloudflare_Contracts_4
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Templates {
    public struct Examples: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Templates {
    public var examples: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Examples.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.letter.templates.examples.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter {
    public struct Template: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter {
    public func template(_ templateId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Template { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Letter.Template {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostLetterTemplateCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.letter.templates.get(accountId: self.accountId, templateId: self.templateId)
    }

    public func replace(body: String? = nil, category: String? = nil, description: String? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PostLetterTemplateCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.letter.templates.replace(
            accountId: self.accountId,
            templateId: self.templateId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter.Templates.Request.Replace(body: body, category: category, description: description, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.letter.templates.delete(accountId: self.accountId, templateId: self.templateId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct Logo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public var logo: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo {
    public struct Matches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo {
    public var matches: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo.Matches { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo.Matches {
    public func list(
        queryId: String,
        offset: String? = nil,
        limit: String? = nil,
        download: String? = nil,
        orderBy: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.OrderBy? = nil,
        order: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Reply.List {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.logo.matches.list(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Matches.Request.ListQuery(
                queryId: queryId,
                offset: offset,
                limit: limit,
                download: download,
                orderBy: orderBy,
                order: order
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo {
    public struct Queries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo {
    public var queries: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo.Queries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo.Queries {
    public func list(id: String? = nil, download: String? = nil) async throws(Cloudflare.Failure) -> [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Reply.List] {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.logo.queries.list(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Request.ListQuery(id: id, download: download)
        )
    }

    public func create(imageData: String, similarityThreshold: Double, tag: String, searchLookback: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PostInsertDomainQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.logo.queries.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Queries.Request.Create(
                imageData: imageData,
                similarityThreshold: similarityThreshold,
                tag: tag,
                searchLookback: searchLookback
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo {
    public var search: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo.Search {
    public func create(
        imageData: String,
        showHistoric: String? = nil,
        download: String? = nil,
        scoreThreshold: Double? = nil,
        topK: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.logo.search.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Request.CreateQuery(showHistoric: showHistoric, download: download),
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo.Search.Request.Create(imageData: imageData, scoreThreshold: scoreThreshold, topK: topK)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo {
    public func query(_ queryId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo.Query { .init(contract: contract, accountId: accountId, queryId: queryId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Logo.Query {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.logo.queries.delete(accountId: self.accountId, queryId: self.queryId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct Queries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public var queries: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Queries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct TakedownNotices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public var takedownNotices: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.TakedownNotices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.TakedownNotices {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Reply.GetAccountId {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.get(accountId: self.accountId)
    }

    public func create(
        domain: String,
        matchId: Int64? = nil,
        matchType: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.MatchType? = nil,
        queryId: Int64? = nil,
        status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create.Status? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.Notice {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Create(domain: domain, matchId: matchId, matchType: matchType, queryId: queryId, status: status)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.TakedownNotices {
    public struct Lookup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.TakedownNotices {
    public var lookup: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup {
    public func create(
        domains: [String],
        queryId: Int64? = nil,
        queryIds: [Int64]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.lookup.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Lookup.Request.Create(domains: domains, queryId: queryId, queryIds: queryIds)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct TotalQueries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public var totalQueries: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.TotalQueries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.TotalQueries {
    public func list() async throws(Cloudflare.Failure) -> [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries.Reply.List] {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.totalQueries.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct Url: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public var url: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url {
    public struct Info: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url {
    public var info: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url.Info { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url.Info {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        urlId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Reply.List {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.url.info.list(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info.Request.ListQuery(url: url, urlId: urlId)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url {
    public struct Submit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url {
    public var submit: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url.Submit { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Url.Submit {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.url.submit.create(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit.Request.CreateQuery(url: url)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct Query: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public func query(_ queryId: Int64) -> Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Query { .init(contract: contract, accountId: accountId, queryId: queryId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Query {
    public struct Matches: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Query {
    public var matches: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Query.Matches { .init(contract: contract, accountId: accountId, queryId: queryId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Query {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queryId: Int64
        package let domainId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Query {
    public func domain(_ domainId: Int64) -> Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Query.Domain {
        .init(contract: contract, accountId: accountId, queryId: queryId, domainId: domainId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Query.Domain {
    public func dismiss() async throws(Cloudflare.Failure) -> Cloudflare.PostDismissMatchReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.queries.matches.dismiss(accountId: self.accountId, queryId: self.queryId, domainId: self.domainId)
    }

    public func undismiss() async throws(Cloudflare.Failure) -> Cloudflare.PostDismissMatchReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.queries.matches.undismiss(accountId: self.accountId, queryId: self.queryId, domainId: self.domainId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public struct Notice: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let noticeId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection {
    public func notice(_ noticeId: Int64) -> Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice { .init(contract: contract, accountId: accountId, noticeId: noticeId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.Notice {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.get(accountId: self.accountId, noticeId: self.noticeId)
    }

    public func replace(
        domain: String? = nil,
        matchId: Int64? = nil,
        matchType: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.MatchType? = nil,
        queryId: Int64? = nil,
        status: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace.Status? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.Notice {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.replace(
            accountId: self.accountId,
            noticeId: self.noticeId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Request.Replace(domain: domain, matchId: matchId, matchType: matchType, queryId: queryId, status: status)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.delete(accountId: self.accountId, noticeId: self.noticeId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice {
    public struct Letters: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let noticeId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice {
    public var letters: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice.Letters { .init(contract: contract, accountId: accountId, noticeId: noticeId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice.Letters {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Reply.GetAccountIdNoticeId {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.letters.get(accountId: self.accountId, noticeId: self.noticeId)
    }

    public func create(fields: Cloudflare.Fields2, templateId: String) async throws(Cloudflare.Failure) -> Cloudflare.PostTakedownLetterCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.letters.create(
            accountId: self.accountId,
            noticeId: self.noticeId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices.Letters.Request.Create(fields: fields, templateId: templateId)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice {
    public struct Letter: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let noticeId: Int64
        package let letterId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice {
    public func letter(_ letterId: Int64) -> Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice.Letter {
        .init(contract: contract, accountId: accountId, noticeId: noticeId, letterId: letterId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice.Letter {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostTakedownLetterCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.letters.get(accountId: self.accountId, noticeId: self.noticeId, letterId: self.letterId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteDeleteDomainQueryReply {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.letters.delete(accountId: self.accountId, noticeId: self.noticeId, letterId: self.letterId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice.Letter {
    public struct Pdf: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let noticeId: Int64
        package let letterId: Int64
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice.Letter {
    public var pdf: Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice.Letter.Pdf { .init(contract: contract, accountId: accountId, noticeId: noticeId, letterId: letterId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.BrandProtection.Notice.Letter.Pdf {
    public func get() async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.cloudforceOne.v2.brandProtection.takedownNotices.letters.pdf.get(accountId: self.accountId, noticeId: self.noticeId, letterId: self.letterId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct Collections: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public var collections: Cloudflare.Path.Account.CloudforceOne.V2.Collections { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.Collections {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.List {
        try await self.contract.accounts.cloudforceOne.v2.collections.list(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.ListQuery(page: page, limit: limit)
        )
    }

    public func create(
        _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateBody
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.collections.create(accountId: self.accountId, request)
    }

    public func createMultipart(
        file: HTTP.Body.Multipart.File,
        name: String,
        description: String? = nil,
        metadata: String? = nil,
        projectId: String? = nil,
        tags: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Reply.CreateMultipart {
        try await self.contract.accounts.cloudforceOne.v2.collections.createMultipart(
            accountId: self.accountId,
            CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Request.CreateMultipart(file: file, name: name, description: description, metadata: metadata, projectId: projectId, tags: tags)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public struct CredentialMonitor: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2 {
    public var credentialMonitor: Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor {
    public struct Domains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor {
    public var domains: Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor.Domains { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.CredentialMonitor.Domains {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.List {
        try await self.contract.accounts.cloudforceOne.v2.credentialMonitor.domains.list(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(domain: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.credentialMonitor.domains.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.CredentialMonitor.Domains.Request.Create(domain: domain)
        )
    }
}
