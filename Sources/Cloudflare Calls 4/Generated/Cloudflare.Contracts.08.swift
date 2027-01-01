public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Calls_3
public import Cloudflare_Contracts_4
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_8
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Articles: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public var articles: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles {
    public func get(
        cursor: String? = nil,
        perPage: Int64? = nil,
        feedId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        articleId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        read: Bool? = nil,
        tagId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        tagCategoryId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        tag: String? = nil,
        tagCategory: String? = nil,
        includeTotal: Bool? = nil,
        search: String? = nil,
        publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fetchedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fetchedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        feedCategory: String? = nil,
        feedCategoryId: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.FeedCategoryId]? = nil,
        sourceType: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.SourceType? = nil,
        tagAppliedBy: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.TagAppliedBy? = nil,
        pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        minRelevance: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.MinRelevance? = nil,
        severity: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.Severity]? = nil,
        sort: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery(
                cursor: cursor,
                perPage: perPage,
                feedId: feedId,
                articleId: articleId,
                read: read,
                tagId: tagId,
                tagCategoryId: tagCategoryId,
                tag: tag,
                tagCategory: tagCategory,
                includeTotal: includeTotal,
                search: search,
                publishedAfter: publishedAfter,
                publishedBefore: publishedBefore,
                fetchedAfter: fetchedAfter,
                fetchedBefore: fetchedBefore,
                feedCategory: feedCategory,
                feedCategoryId: feedCategoryId,
                sourceType: sourceType,
                tagAppliedBy: tagAppliedBy,
                pirId: pirId,
                minRelevance: minRelevance,
                severity: severity,
                sort: sort
            )
        )
    }

    public func update(
        articleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        read: Bool
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.update(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.UpdateAccountIdRequest(articleIds: articleIds, read: read)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles {
    public struct Relevance: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles {
    public var relevance: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Relevance { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Relevance {
    public struct Aggregate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Relevance {
    public var aggregate: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate {
    public func get(
        publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        read: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.relevance.aggregate.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate.Request.GetQuery(publishedAfter: publishedAfter, publishedBefore: publishedBefore, read: read)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles {
    public struct Severity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles {
    public var severity: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Severity { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Severity {
    public struct Aggregate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Severity {
    public var aggregate: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate {
    public func get(
        publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        read: Bool? = nil,
        pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        minRelevance: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request.GetQuery.MinRelevance? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.severity.aggregate.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request.GetQuery(
                publishedAfter: publishedAfter,
                publishedBefore: publishedBefore,
                read: read,
                pirId: pirId,
                minRelevance: minRelevance
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Categories: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public var categories: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Categories { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Categories {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.categories.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Feeds: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public var feeds: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feeds { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feeds {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        limit: Int64? = nil,
        sort: String? = nil,
        category: String? = nil,
        sourceType: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.GetQuery.SourceType? = nil,
        enabled: Bool? = nil,
        status: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.feeds.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.GetQuery(
                page: page,
                perPage: perPage,
                limit: limit,
                sort: sort,
                category: category,
                sourceType: sourceType,
                enabled: enabled,
                status: status
            )
        )
    }

    public func create(
        categoryId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Create.CategoryId? = nil,
        curatedFeedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        displayName: String? = nil,
        enabled: Bool? = nil,
        pollIntervalS: Int64? = nil,
        taggingEnabled: Bool? = nil,
        title: String? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RssFeedCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.feeds.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Create(
                categoryId: categoryId,
                curatedFeedId: curatedFeedId,
                displayName: displayName,
                enabled: enabled,
                pollIntervalS: pollIntervalS,
                taggingEnabled: taggingEnabled,
                title: title,
                url: url
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feeds {
    public struct Poll: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feeds {
    public var poll: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feeds.Poll { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feeds.Poll {
    public func create(
        feedId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request.CreateQuery.FeedId? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Reply.Create {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.feeds.poll.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll.Request.CreateQuery(feedId: feedId)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Indicators: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public var indicators: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Indicators { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Indicators {
    public func get(
        feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        value: String? = nil,
        search: String? = nil,
        perPage: Int64? = nil,
        sort: String? = nil,
        includeTotal: Bool? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.indicators.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators.Request.GetQuery(
                feedId: feedId,
                articleId: articleId,
                value: value,
                search: search,
                perPage: perPage,
                sort: sort,
                includeTotal: includeTotal,
                cursor: cursor
            )
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Search: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public var search: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Search { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Search {
    public func get(
        query: String,
        maxResults: Cloudflare.Change<String>? = nil,
        feedId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.search.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search.Request.GetQuery(query: query, maxResults: maxResults, feedId: feedId)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Skills: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public var skills: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Skills { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Skills {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.skills.get(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.GetAccountIdQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        name: String,
        outputSchema: String,
        prompt: String,
        type: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.skills.create(
            accountId: self.accountId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Create(name: name, outputSchema: outputSchema, prompt: prompt, type: type)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Article: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public func article(_ articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
        .init(contract: contract, accountId: accountId, articleId: articleId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.get(accountId: self.accountId, articleId: self.articleId)
    }

    public func update(read: Bool) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.update(
            accountId: self.accountId,
            articleId: self.articleId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.UpdateAccountIdArticleId(read: read)
        )
    }

    public func reprocess() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.reprocess(
            accountId: self.accountId,
            articleId: self.articleId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.Reprocess()
        )
    }

    public func tag() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.tag(accountId: self.accountId, articleId: self.articleId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public struct Content: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public var content: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Content { .init(contract: contract, accountId: accountId, articleId: articleId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Content {
    public func get(format: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request.GetQuery.Format? = nil) async throws(Cloudflare.Failure) -> String {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.content.get(
            accountId: self.accountId,
            articleId: self.articleId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request.GetQuery(format: format)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public struct Processing: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public var processing: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Processing { .init(contract: contract, accountId: accountId, articleId: articleId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Processing {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.processing.get(accountId: self.accountId, articleId: self.articleId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public struct Skills: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public var skills: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Skills { .init(contract: contract, accountId: accountId, articleId: articleId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Skills {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.skills.get(accountId: self.accountId, articleId: self.articleId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public struct Tags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public var tags: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Tags { .init(contract: contract, accountId: accountId, articleId: articleId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Tags {
    public func create(tagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.RssArticleTagAddReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.tags.create(
            accountId: self.accountId,
            articleId: self.articleId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tags.Request.Create(tagId: tagId)
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public struct Skill: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let skillId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public func skill(_ skillId: String) -> Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Skill {
        .init(contract: contract, accountId: accountId, articleId: articleId, skillId: skillId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Skill {
    public func run() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.skills.run(
            accountId: self.accountId,
            articleId: self.articleId,
            skillId: self.skillId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Request.Run()
        )
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Skill {
    public struct Output: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let skillId: String
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Skill {
    public var output: Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Skill.Output { .init(contract: contract, accountId: accountId, articleId: articleId, skillId: skillId) }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Skill.Output {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.skills.output.get(accountId: self.accountId, articleId: self.articleId, skillId: self.skillId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public struct Tag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let tagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article {
    public func tag(_ tagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Tag {
        .init(contract: contract, accountId: accountId, articleId: articleId, tagId: tagId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Article.Tag {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.RssArticleTagAddReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.articles.tags.delete(accountId: self.accountId, articleId: self.articleId, tagId: self.tagId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public struct Feed: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals {
    public func feed(_ feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed {
        .init(contract: contract, accountId: accountId, feedId: feedId)
    }
}

extension Cloudflare.Path.Account.CloudforceOne.V2.ThreatSignals.Feed {
    public func update(
        categoryId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Update.CategoryId? = nil,
        displayName: String? = nil,
        enabled: Bool? = nil,
        pollIntervalS: Int64? = nil,
        taggingEnabled: Bool? = nil,
        title: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RssFeedCreateReply {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.feeds.update(
            accountId: self.accountId,
            feedId: self.feedId,
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Update(
                categoryId: categoryId,
                displayName: displayName,
                enabled: enabled,
                pollIntervalS: pollIntervalS,
                taggingEnabled: taggingEnabled,
                title: title
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete {
        try await self.contract.accounts.cloudforceOne.v2.threatSignals.feeds.delete(accountId: self.accountId, feedId: self.feedId)
    }
}
