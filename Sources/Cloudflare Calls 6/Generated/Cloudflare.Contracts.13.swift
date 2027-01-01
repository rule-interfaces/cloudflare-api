public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_24
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Cloudflare.Path.Account.PayPerUse.Buyer {
    public struct UsageStats: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse.Buyer {
    public var usageStats: Cloudflare.Path.Account.PayPerUse.Buyer.UsageStats { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Buyer.UsageStats {
    public func get(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        publisherId: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUOperatorUsageStatsResponse {
        try await self.contract.accounts.payPerUse.buyer.usageStats.get(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PayPerUse.Buyer.UsageStats.Request.GetQuery(since: since, until: until, publisherId: publisherId, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public struct Deals: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public var deals: Cloudflare.Path.Account.PayPerUse.Deals { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Deals {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUDealsResponse {
        try await self.contract.accounts.payPerUse.deals.get(accountId: self.accountId, CloudflareContracts24.Accounts.PayPerUse.Deals.Request.GetAccountIdQuery(page: page, perPage: perPage))
    }

    public func create(
        publisherId: String,
        labels: [String]? = nil,
        prices: [Cloudflare.PayPerCrawlPPUAgreementRequest]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUDealResponse {
        try await self.contract.accounts.payPerUse.deals.create(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Create(publisherId: publisherId, labels: labels, prices: prices)
        )
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public struct EnabledPublishers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public var enabledPublishers: Cloudflare.Path.Account.PayPerUse.EnabledPublishers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.EnabledPublishers {
    public func get(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlEnabledPublishersResponse {
        try await self.contract.accounts.payPerUse.enabledPublishers.get(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PayPerUse.EnabledPublishers.Request.GetQuery(cursor: cursor, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public struct Publisher: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public var publisher: Cloudflare.Path.Account.PayPerUse.Publisher { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher {
    public struct Balance: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher {
    public var balance: Cloudflare.Path.Account.PayPerUse.Publisher.Balance { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher.Balance {
    public func get(billable: Bool? = nil, perPage: Int64? = nil, cursor: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherBalanceResponse {
        try await self.contract.accounts.payPerUse.publisher.balance.get(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PayPerUse.Publisher.Balance.Request.GetQuery(billable: billable, perPage: perPage, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher {
    public struct Configuration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher {
    public var configuration: Cloudflare.Path.Account.PayPerUse.Publisher.Configuration { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher.Configuration {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherConfigurationResponse {
        try await self.contract.accounts.payPerUse.publisher.configuration.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher {
    public struct SuggestedPricing: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher {
    public var suggestedPricing: Cloudflare.Path.Account.PayPerUse.Publisher.SuggestedPricing { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher.SuggestedPricing {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse {
        try await self.contract.accounts.payPerUse.publisher.suggestedPricing.get(accountId: self.accountId)
    }

    public func replace(prices: [Cloudflare.PayPerCrawlPPUPublisherSuggestedPrice]) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherSuggestedPricingResponse {
        try await self.contract.accounts.payPerUse.publisher.suggestedPricing.replace(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PayPerUse.Publisher.SuggestedPricing.Request.Replace(prices: prices)
        )
    }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher {
    public struct UsageStats: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher {
    public var usageStats: Cloudflare.Path.Account.PayPerUse.Publisher.UsageStats { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Publisher.UsageStats {
    public func get(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        buyerId: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherUsageStatsResponse {
        try await self.contract.accounts.payPerUse.publisher.usageStats.get(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PayPerUse.Publisher.UsageStats.Request.GetQuery(since: since, until: until, buyerId: buyerId, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public struct Publishers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public var publishers: Cloudflare.Path.Account.PayPerUse.Publishers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.Publishers {
    public func get(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUPublisherCatalogResponse {
        try await self.contract.accounts.payPerUse.publishers.get(accountId: self.accountId, CloudflareContracts24.Accounts.PayPerUse.Publishers.Request.GetQuery(cursor: cursor, perPage: perPage))
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public struct UsageReports: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public var usageReports: Cloudflare.Path.Account.PayPerUse.UsageReports { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PayPerUse.UsageReports {
    public func create(_ request: [Byte]) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlUsageReportCreatedResponse {
        try await self.contract.accounts.payPerUse.usageReports.create(accountId: self.accountId, request).body
    }

    public func createReply(_ request: [Byte]) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.PayPerCrawlUsageReportCreatedResponse> {
        try await self.contract.accounts.payPerUse.usageReports.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public struct Deal: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let dealId: String
    }
}

extension Cloudflare.Path.Account.PayPerUse {
    public func deal(_ dealId: String) -> Cloudflare.Path.Account.PayPerUse.Deal { .init(contract: contract, accountId: accountId, dealId: dealId) }
}

extension Cloudflare.Path.Account.PayPerUse.Deal {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUDealResponse {
        try await self.contract.accounts.payPerUse.deals.get(accountId: self.accountId, dealId: self.dealId)
    }

    public func update() async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlPPUDealResponse {
        try await self.contract.accounts.payPerUse.deals.update(accountId: self.accountId, dealId: self.dealId, CloudflareContracts24.Accounts.PayPerUse.Deals.Request.Update())
    }
}

extension Cloudflare.Path.Account {
    public struct PaymentMethods: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var paymentMethods: Cloudflare.Path.Account.PaymentMethods { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.PaymentMethods {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentMethodResponseCollection {
        try await self.contract.accounts.paymentMethods.list(accountId: self.accountId, CloudflareContracts24.Accounts.PaymentMethods.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        address: String? = nil,
        address2: String? = nil,
        bankAccountType: String? = nil,
        bankCode: String? = nil,
        bankCountry: String? = nil,
        bankName: String? = nil,
        bankRoutingNumber: String? = nil,
        cashappCashTag: String? = nil,
        city: String? = nil,
        country: String? = nil,
        default: Bool? = nil,
        deviceData: String? = nil,
        expirationDate: String? = nil,
        firstName: String? = nil,
        id: String? = nil,
        lastFour: String? = nil,
        lastName: String? = nil,
        nickName: String? = nil,
        paymentAccountEmail: String? = nil,
        paymentEmail: String? = nil,
        paymentGateway: String? = nil,
        paymentNonce: String? = nil,
        state: String? = nil,
        type: CloudflareContracts24.Accounts.PaymentMethods.Request.Create.TypeValue? = nil,
        zipcode: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPaymentMethodResponseSingle {
        try await self.contract.accounts.paymentMethods.create(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.PaymentMethods.Request.Create(
                address: address,
                address2: address2,
                bankAccountType: bankAccountType,
                bankCode: bankCode,
                bankCountry: bankCountry,
                bankName: bankName,
                bankRoutingNumber: bankRoutingNumber,
                cashappCashTag: cashappCashTag,
                city: city,
                country: country,
                default: `default`,
                deviceData: deviceData,
                expirationDate: expirationDate,
                firstName: firstName,
                id: id,
                lastFour: lastFour,
                lastName: lastName,
                nickName: nickName,
                paymentAccountEmail: paymentAccountEmail,
                paymentEmail: paymentEmail,
                paymentGateway: paymentGateway,
                paymentNonce: paymentNonce,
                state: state,
                type: type,
                zipcode: zipcode
            )
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Pcaps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var pcaps: Cloudflare.Path.Account.Pcaps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pcaps {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsCollectionResponse { try await self.contract.accounts.pcaps.list(accountId: self.accountId) }

    public func create(_ request: Cloudflare.MagicVisibilityPcapsPcapsRequestPcap) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsSingleResponse {
        try await self.contract.accounts.pcaps.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Pcaps {
    public struct Ownership: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Pcaps {
    public var ownership: Cloudflare.Path.Account.Pcaps.Ownership { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pcaps.Ownership {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsOwnershipCollection { try await self.contract.accounts.pcaps.ownership.list(accountId: self.accountId) }

    public func create(destinationConf: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse {
        try await self.contract.accounts.pcaps.ownership.create(accountId: self.accountId, CloudflareContracts24.Accounts.Pcaps.Ownership.Request.Create(destinationConf: destinationConf))
    }
}

extension Cloudflare.Path.Account.Pcaps.Ownership {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Pcaps.Ownership {
    public var validate: Cloudflare.Path.Account.Pcaps.Ownership.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pcaps.Ownership.Validate {
    public func create(destinationConf: String, ownershipChallenge: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsOwnershipSingleResponse {
        try await self.contract.accounts.pcaps.ownership.validate.create(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.Pcaps.Ownership.Validate.Request.Create(destinationConf: destinationConf, ownershipChallenge: ownershipChallenge)
        )
    }
}

extension Cloudflare.Path.Account.Pcaps {
    public struct OwnershipStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let ownershipId: String
    }
}

extension Cloudflare.Path.Account.Pcaps {
    public func ownership(_ ownershipId: String) -> Cloudflare.Path.Account.Pcaps.OwnershipStep { .init(contract: contract, accountId: accountId, ownershipId: ownershipId) }
}

extension Cloudflare.Path.Account.Pcaps.OwnershipStep {
    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.pcaps.ownership.delete(accountId: self.accountId, ownershipId: self.ownershipId) }
}

extension Cloudflare.Path.Account {
    public struct Pipelines: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var pipelines: Cloudflare.Path.Account.Pipelines { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pipelines {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(search: String? = nil, page: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.Reply.GetAccountIdQuery {
        try await self.contract.accounts.pipelines.get(accountId: self.accountId, CloudflareContracts24.Accounts.Pipelines.Request.GetAccountIdQuery(search: search, page: page, perPage: perPage))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        destination: CloudflareContracts24.Accounts.Pipelines.Request.Create.Destination,
        name: String,
        source: [CloudflareContracts24.Accounts.Pipelines.Request.Create.Source]
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply {
        try await self.contract.accounts.pipelines.create(accountId: self.accountId, CloudflareContracts24.Accounts.Pipelines.Request.Create(destination: destination, name: name, source: source))
    }
}

extension Cloudflare.Path.Account.Pipelines {
    public struct V1: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Pipelines {
    public var v1: Cloudflare.Path.Account.Pipelines.V1 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public struct Pipelines: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public var pipelines: Cloudflare.Path.Account.Pipelines.V1.Pipelines { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pipelines.V1.Pipelines {
    public func list(page: Int64? = nil, perPage: Int64? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply.List {
        try await self.contract.accounts.pipelines.v1.pipelines.list(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Request.ListQuery(page: page, perPage: perPage, name: name)
        )
    }

    public func create(name: String, sql: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Reply.Create {
        try await self.contract.accounts.pipelines.v1.pipelines.create(accountId: self.accountId, CloudflareContracts24.Accounts.Pipelines.V1.Pipelines.Request.Create(name: name, sql: sql))
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public struct Sinks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public var sinks: Cloudflare.Path.Account.Pipelines.V1.Sinks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pipelines.V1.Sinks {
    public func list(
        pipelineId: String? = nil,
        name: String? = nil,
        orderBy: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.List {
        try await self.contract.accounts.pipelines.v1.sinks.list(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.ListQuery(pipelineId: pipelineId, name: name, orderBy: orderBy, direction: direction, page: page, perPage: perPage)
        )
    }

    public func create(
        name: String,
        type: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.TypeValue,
        config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create.Config? = nil,
        format: Cloudflare.CloudflarePipelinesSinkFormat? = nil,
        schema: Cloudflare.CloudflarePipelinesConnectionSchema? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Reply.Create {
        try await self.contract.accounts.pipelines.v1.sinks.create(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Create(name: name, type: type, config: config, format: format, schema: schema)
        )
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public struct Streams: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public var streams: Cloudflare.Path.Account.Pipelines.V1.Streams { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pipelines.V1.Streams {
    public func list(
        pipelineId: String? = nil,
        name: String? = nil,
        orderBy: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.OrderBy? = nil,
        direction: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.Streams.Reply.List {
        try await self.contract.accounts.pipelines.v1.streams.list(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.ListQuery(pipelineId: pipelineId, name: name, orderBy: orderBy, direction: direction, page: page, perPage: perPage)
        )
    }

    public func create(
        name: String,
        format: Cloudflare.CloudflarePipelinesFormat? = nil,
        http: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create.Http? = nil,
        schema: Cloudflare.CloudflarePipelinesConnectionSchema? = nil,
        workerBinding: CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create.WorkerBinding? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesV1StreamsReply {
        try await self.contract.accounts.pipelines.v1.streams.create(
            accountId: self.accountId,
            CloudflareContracts24.Accounts.Pipelines.V1.Streams.Request.Create(name: name, format: format, http: http, schema: schema, workerBinding: workerBinding)
        )
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public struct ValidateSql: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public var validateSql: Cloudflare.Path.Account.Pipelines.V1.ValidateSql { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Pipelines.V1.ValidateSql {
    public func create(sql: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Reply.Create {
        try await self.contract.accounts.pipelines.v1.validateSql.create(accountId: self.accountId, CloudflareContracts24.Accounts.Pipelines.V1.ValidateSql.Request.Create(sql: sql))
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public struct Pipeline: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let pipelineId: String
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public func pipeline(_ pipelineId: String) -> Cloudflare.Path.Account.Pipelines.V1.Pipeline { .init(contract: contract, accountId: accountId, pipelineId: pipelineId) }
}

extension Cloudflare.Path.Account.Pipelines.V1.Pipeline {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply {
        try await self.contract.accounts.pipelines.v1.pipelines.get(accountId: self.accountId, pipelineId: self.pipelineId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply {
        try await self.contract.accounts.pipelines.v1.pipelines.delete(accountId: self.accountId, pipelineId: self.pipelineId)
    }

    public func updateTables() async throws(Cloudflare.Failure) -> Cloudflare.GetV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply {
        try await self.contract.accounts.pipelines.v1.pipelines.updateTables(accountId: self.accountId, pipelineId: self.pipelineId)
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public struct Sink: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sinkId: String
    }
}

extension Cloudflare.Path.Account.Pipelines.V1 {
    public func sink(_ sinkId: String) -> Cloudflare.Path.Account.Pipelines.V1.Sink { .init(contract: contract, accountId: accountId, sinkId: sinkId) }
}

extension Cloudflare.Path.Account.Pipelines.V1.Sink {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply {
        try await self.contract.accounts.pipelines.v1.sinks.get(accountId: self.accountId, sinkId: self.sinkId)
    }

    public func update(
        config: CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Update.Config
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetV4AccountsByAccountIdPipelinesV1SinksBySinkIdReply {
        try await self.contract.accounts.pipelines.v1.sinks.update(accountId: self.accountId, sinkId: self.sinkId, CloudflareContracts24.Accounts.Pipelines.V1.Sinks.Request.Update(config: config))
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.DeleteV4AccountsByAccountIdPipelinesV1PipelinesByPipelineIdReply {
        try await self.contract.accounts.pipelines.v1.sinks.delete(accountId: self.accountId, sinkId: self.sinkId)
    }
}
