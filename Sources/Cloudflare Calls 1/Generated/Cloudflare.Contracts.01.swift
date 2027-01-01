public import Async_Sequence
public import Cloudflare_Contracts_42
public import Cloudflare_Contracts_43
public import Cloudflare_Contracts_44
public import Cloudflare_Contracts_45
public import Cloudflare_Contracts_46
public import Cloudflare_Contracts_47
public import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_6
public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON

extension CloudflareContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accounts: CloudflareContracts48.Accounts { get }
            var ai: CloudflareContracts42.Ai { get }
            var analytics: CloudflareContracts42.Analytics { get }
            var billing: CloudflareContracts43.Billing { get }
            var certificates: CloudflareContracts43.Certificates { get }
            var cws: CloudflareContracts43.Cws { get }
            var dns: CloudflareContracts43.Dns { get }
            var feedback: CloudflareContracts43.Feedback { get }
            var `internal`: CloudflareContracts43.Internal { get }
            var ips: CloudflareContracts43.Ips { get }
            var live: CloudflareContracts43.Live { get }
            var memberships: CloudflareContracts43.Memberships { get }
            var oauth: CloudflareContracts43.Oauth { get }
            var organizations: CloudflareContracts43.Organizations { get }
            var pages: CloudflareContracts43.Pages { get }
            var produce: CloudflareContracts43.Produce { get }
            var radar: CloudflareContracts47.Radar { get }
            var ready: CloudflareContracts43.Ready { get }
            var signedUrl: CloudflareContracts43.SignedUrl { get }
            var subscriptions: CloudflareContracts43.Subscriptions { get }
            var tenants: CloudflareContracts43.Tenants { get }
            var user: CloudflareContracts44.User { get }
            var versions: CloudflareContracts44.Versions { get }
            var workers: CloudflareContracts44.Workers { get }
            var zones: CloudflareContracts47.Zones { get }
            var access: CloudflareContracts44.Access { get }
            var customCsrs: CloudflareContracts45.CustomCsrs { get }
            var customNs: CloudflareContracts45.CustomNs { get }
            var customPages: CloudflareContracts45.CustomPages { get }
            var dnsRecords: CloudflareContracts45.DnsRecords { get }
            var dnsSettings: CloudflareContracts45.DnsSettings { get }
            var email: CloudflareContracts45.Email { get }
            var entitlements: CloudflareContracts45.Entitlements { get }
            var firewall: CloudflareContracts45.Firewall { get }
            var intel: CloudflareContracts45.Intel { get }
            var loadBalancers: CloudflareContracts45.LoadBalancers { get }
            var logpush: CloudflareContracts45.Logpush { get }
            var logs: CloudflareContracts45.Logs { get }
            var media: CloudflareContracts45.Media { get }
            var monetization: CloudflareContracts45.Monetization { get }
            var rulesets: CloudflareContracts45.Rulesets { get }
            var securityCenter: CloudflareContracts46.SecurityCenter { get }
            var stream: CloudflareContracts46.Stream { get }
            var tags: CloudflareContracts46.Tags { get }
            var waitingRooms: CloudflareContracts46.WaitingRooms { get }
        }
    }
}

extension CloudflareContracts.API: HTTP.Interface {}

extension CloudflareContracts.API {
    public typealias Accounts = CloudflareContracts48.Accounts
}

extension CloudflareContracts.API {
    public typealias Ai = CloudflareContracts42.Ai
}

extension CloudflareContracts.API {
    public typealias Analytics = CloudflareContracts42.Analytics
}

extension CloudflareContracts.API {
    public typealias Billing = CloudflareContracts43.Billing
}

extension CloudflareContracts.API {
    public typealias Certificates = CloudflareContracts43.Certificates
}

extension CloudflareContracts.API {
    public typealias Cws = CloudflareContracts43.Cws
}

extension CloudflareContracts.API {
    public typealias Dns = CloudflareContracts43.Dns
}

extension CloudflareContracts.API {
    public typealias Feedback = CloudflareContracts43.Feedback
}

extension CloudflareContracts.API {
    public typealias Internal = CloudflareContracts43.Internal
}

extension CloudflareContracts.API {
    public typealias Ips = CloudflareContracts43.Ips
}

extension CloudflareContracts.API {
    public typealias Live = CloudflareContracts43.Live
}

extension CloudflareContracts.API {
    public typealias Memberships = CloudflareContracts43.Memberships
}

extension CloudflareContracts.API {
    public typealias Oauth = CloudflareContracts43.Oauth
}

extension CloudflareContracts.API {
    public typealias Organizations = CloudflareContracts43.Organizations
}

extension CloudflareContracts.API {
    public typealias Pages = CloudflareContracts43.Pages
}

extension CloudflareContracts.API {
    public typealias Produce = CloudflareContracts43.Produce
}

extension CloudflareContracts.API {
    public typealias Radar = CloudflareContracts47.Radar
}

extension CloudflareContracts.API {
    public typealias Ready = CloudflareContracts43.Ready
}

extension CloudflareContracts.API {
    public typealias SignedUrl = CloudflareContracts43.SignedUrl
}

extension CloudflareContracts.API {
    public typealias Subscriptions = CloudflareContracts43.Subscriptions
}

extension CloudflareContracts.API {
    public typealias Tenants = CloudflareContracts43.Tenants
}

extension CloudflareContracts.API {
    public typealias User = CloudflareContracts44.User
}

extension CloudflareContracts.API {
    public typealias Versions = CloudflareContracts44.Versions
}

extension CloudflareContracts.API {
    public typealias Workers = CloudflareContracts44.Workers
}

extension CloudflareContracts.API {
    public typealias Zones = CloudflareContracts47.Zones
}

extension CloudflareContracts.API {
    public typealias Access = CloudflareContracts44.Access
}

extension CloudflareContracts.API {
    public typealias CustomCsrs = CloudflareContracts45.CustomCsrs
}

extension CloudflareContracts.API {
    public typealias CustomNs = CloudflareContracts45.CustomNs
}

extension CloudflareContracts.API {
    public typealias CustomPages = CloudflareContracts45.CustomPages
}

extension CloudflareContracts.API {
    public typealias DnsRecords = CloudflareContracts45.DnsRecords
}

extension CloudflareContracts.API {
    public typealias DnsSettings = CloudflareContracts45.DnsSettings
}

extension CloudflareContracts.API {
    public typealias Email = CloudflareContracts45.Email
}

extension CloudflareContracts.API {
    public typealias Entitlements = CloudflareContracts45.Entitlements
}

extension CloudflareContracts.API {
    public typealias Firewall = CloudflareContracts45.Firewall
}

extension CloudflareContracts.API {
    public typealias Intel = CloudflareContracts45.Intel
}

extension CloudflareContracts.API {
    public typealias LoadBalancers = CloudflareContracts45.LoadBalancers
}

extension CloudflareContracts.API {
    public typealias Logpush = CloudflareContracts45.Logpush
}

extension CloudflareContracts.API {
    public typealias Logs = CloudflareContracts45.Logs
}

extension CloudflareContracts.API {
    public typealias Media = CloudflareContracts45.Media
}

extension CloudflareContracts.API {
    public typealias Monetization = CloudflareContracts45.Monetization
}

extension CloudflareContracts.API {
    public typealias Rulesets = CloudflareContracts45.Rulesets
}

extension CloudflareContracts.API {
    public typealias SecurityCenter = CloudflareContracts46.SecurityCenter
}

extension CloudflareContracts.API {
    public typealias Stream = CloudflareContracts46.Stream
}

extension CloudflareContracts.API {
    public typealias Tags = CloudflareContracts46.Tags
}

extension CloudflareContracts.API {
    public typealias WaitingRooms = CloudflareContracts46.WaitingRooms
}

extension Cloudflare {
    public struct Path: Sendable {
        package let contract: CloudflareContracts.API

        public init(_ api: CloudflareContracts.API) { contract = api }
    }
}

extension Cloudflare.Path {
    public struct Accounts: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var accounts: Cloudflare.Path.Accounts { .init(contract: contract) }
}

extension Cloudflare.Path.Accounts {
    public func list(
        name: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts48.Accounts.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseCollectionAccounts {
        try await self.contract.accounts.list(CloudflareContracts48.Accounts.Request.ListQuery(name: name, page: page, perPage: perPage, direction: direction))
    }

    public func create(
        name: String,
        standalone: Bool? = nil,
        type: JSON? = nil,
        unit: CloudflareContracts48.Accounts.Request.Create.Unit? = nil,
        idempotencyKey: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleAccount {
        try await self.contract.accounts.create(
            CloudflareContracts48.Accounts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            CloudflareContracts48.Accounts.Request.Create(name: name, standalone: standalone, type: type, unit: unit)
        )
    }
}

extension Cloudflare.Path {
    public struct Ai: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var ai: Cloudflare.Path.Ai { .init(contract: contract) }
}

extension Cloudflare.Path.Ai {
    public struct Catalog: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Ai {
    public var catalog: Cloudflare.Path.Ai.Catalog { .init(contract: contract) }
}

extension Cloudflare.Path.Ai.Catalog {
    public struct Models: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Ai.Catalog {
    public var models: Cloudflare.Path.Ai.Catalog.Models { .init(contract: contract) }
}

extension Cloudflare.Path.Ai.Catalog.Models {
    public func list(
        search: String? = nil,
        author: String? = nil,
        modality: String? = nil,
        task: String? = nil,
        providerId: String? = nil,
        tags: String? = nil,
        orderBy: CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.OrderBy? = nil,
        orderByDirection: CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery.OrderByDirection? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        examples: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Reply.List {
        try await self.contract.ai.catalog.models.list(
            CloudflareContracts42.Ai.Catalog.Models.Request.ListQuery(
                search: search,
                author: author,
                modality: modality,
                task: task,
                providerId: providerId,
                tags: tags,
                orderBy: orderBy,
                orderByDirection: orderByDirection,
                page: page,
                perPage: perPage,
                examples: examples
            )
        )
    }
}

extension Cloudflare.Path.Ai.Catalog.Models {
    public struct Cf: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Ai.Catalog.Models {
    public var cf: Cloudflare.Path.Ai.Catalog.Models.Cf { .init(contract: contract) }
}

extension Cloudflare.Path.Ai.Catalog.Models.Cf {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let author: String
        package let name: String
    }
}

extension Cloudflare.Path.Ai.Catalog.Models.Cf {
    public func callAsFunction(_ author: String, _ name: String) -> Cloudflare.Path.Ai.Catalog.Models.Cf.Item { .init(contract: contract, author: author, name: name) }
}

extension Cloudflare.Path.Ai.Catalog.Models.Cf.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Cf.Reply.Get {
        try await self.contract.ai.catalog.models.cf.get(author: self.author, name: self.name)
    }
}

extension Cloudflare.Path.Ai.Catalog.Models.Cf.Item {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let author: String
        package let name: String
    }
}

extension Cloudflare.Path.Ai.Catalog.Models.Cf.Item {
    public var schema: Cloudflare.Path.Ai.Catalog.Models.Cf.Item.Schema { .init(contract: contract, author: author, name: name) }
}

extension Cloudflare.Path.Ai.Catalog.Models.Cf.Item.Schema {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Cf.Schema.Reply.Get {
        try await self.contract.ai.catalog.models.cf.schema.get(author: self.author, name: self.name)
    }
}

extension Cloudflare.Path.Ai.Catalog.Models {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let author: String
        package let name: String
    }
}

extension Cloudflare.Path.Ai.Catalog.Models {
    public func callAsFunction(_ author: String, _ name: String) -> Cloudflare.Path.Ai.Catalog.Models.Item { .init(contract: contract, author: author, name: name) }
}

extension Cloudflare.Path.Ai.Catalog.Models.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Reply.Get { try await self.contract.ai.catalog.models.get(author: self.author, name: self.name) }
}

extension Cloudflare.Path.Ai.Catalog.Models.Item {
    public struct Schema: Sendable {
        package let contract: CloudflareContracts.API
        package let author: String
        package let name: String
    }
}

extension Cloudflare.Path.Ai.Catalog.Models.Item {
    public var schema: Cloudflare.Path.Ai.Catalog.Models.Item.Schema { .init(contract: contract, author: author, name: name) }
}

extension Cloudflare.Path.Ai.Catalog.Models.Item.Schema {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts42.Ai.Catalog.Models.Schema.Reply.Get {
        try await self.contract.ai.catalog.models.schema.get(author: self.author, name: self.name)
    }
}

extension Cloudflare.Path {
    public struct Analytics: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var analytics: Cloudflare.Path.Analytics { .init(contract: contract) }
}

extension Cloudflare.Path.Analytics {
    public struct Sql: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Analytics {
    public var sql: Cloudflare.Path.Analytics.Sql { .init(contract: contract) }
}

extension Cloudflare.Path.Analytics.Sql {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(query: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Analytics.Sql.Reply.Get {
        try await self.contract.analytics.sql.get(CloudflareContracts42.Analytics.Sql.Request.GetQuery(query: query))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getStream(query: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.analytics.sql.getStream(CloudflareContracts42.Analytics.Sql.Request.GetQuery(query: query))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        query: String,
        params: CloudflareContracts42.Analytics.Sql.Request.Create.Params? = nil,
        scope: Cloudflare.AnalyticsSqlSqlQueryScope? = nil,
        timeRange: CloudflareContracts42.Analytics.Sql.Request.Create.TimeRange? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Analytics.Sql.Reply.Create {
        try await self.contract.analytics.sql.create(CloudflareContracts42.Analytics.Sql.Request.Create(query: query, params: params, scope: scope, timeRange: timeRange))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createStream(
        query: String,
        params: CloudflareContracts42.Analytics.Sql.Request.Create.Params? = nil,
        scope: Cloudflare.AnalyticsSqlSqlQueryScope? = nil,
        timeRange: CloudflareContracts42.Analytics.Sql.Request.Create.TimeRange? = nil
    ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.analytics.sql.createStream(CloudflareContracts42.Analytics.Sql.Request.Create(query: query, params: params, scope: scope, timeRange: timeRange))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createText(_ request: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Analytics.Sql.Reply.CreateText { try await self.contract.analytics.sql.createText(request) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createTextStream(_ request: String) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure> {
        try await self.contract.analytics.sql.createTextStream(request)
    }
}

extension Cloudflare.Path.Analytics.Sql {
    public struct Introspection: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Analytics.Sql {
    public var introspection: Cloudflare.Path.Analytics.Sql.Introspection { .init(contract: contract) }
}

extension Cloudflare.Path.Analytics.Sql.Introspection {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        accountTag: String,
        includeColumns: Bool? = nil,
        includeCustomAttributes: Bool? = nil,
        includeAttributes: Bool? = nil,
        includeWae: Bool? = nil,
        includeLex: Bool? = nil,
        datasetName: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AnalyticsSqlIntrospectionResponse {
        try await self.contract.analytics.sql.introspection.get(
            CloudflareContracts42.Analytics.Sql.Introspection.Request.GetQuery(
                accountTag: accountTag,
                includeColumns: includeColumns,
                includeCustomAttributes: includeCustomAttributes,
                includeAttributes: includeAttributes,
                includeWae: includeWae,
                includeLex: includeLex,
                datasetName: datasetName
            )
        )
    }
}

extension Cloudflare.Path {
    public struct Billing: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var billing: Cloudflare.Path.Billing { .init(contract: contract) }
}

extension Cloudflare.Path.Billing {
    public struct AddressValidation: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Billing {
    public var addressValidation: Cloudflare.Path.Billing.AddressValidation { .init(contract: contract) }
}

extension Cloudflare.Path.Billing.AddressValidation {
    public func create(
        address: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        country: String? = nil,
        state: String? = nil,
        zipcode: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsAddressValidationResponseSingle {
        try await self.contract.billing.addressValidation.create(
            CloudflareContracts43.Billing.AddressValidation.Request.Create(address: address, address2: address2, city: city, country: country, state: state, zipcode: zipcode)
        )
    }
}

extension Cloudflare.Path.Billing {
    public struct RatePlans: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Billing {
    public var ratePlans: Cloudflare.Path.Billing.RatePlans { .init(contract: contract) }
}

extension Cloudflare.Path.Billing {
    public struct PublicKey: Sendable {
        package let contract: CloudflareContracts.API
        package let publicKey: String
    }
}

extension Cloudflare.Path.Billing {
    public func publicKey(_ publicKey: String) -> Cloudflare.Path.Billing.PublicKey { .init(contract: contract, publicKey: publicKey) }
}

extension Cloudflare.Path.Billing.PublicKey {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.BillSubsRatePlanSimpleResponse { try await self.contract.billing.ratePlans.get(publicKey: self.publicKey) }
}

extension Cloudflare.Path {
    public struct Certificates: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var certificates: Cloudflare.Path.Certificates { .init(contract: contract) }
}

extension Cloudflare.Path.Certificates {
    public func list(zoneId: String, page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection2 {
        try await self.contract.certificates.list(CloudflareContracts43.Certificates.Request.ListQuery(zoneId: zoneId, page: page, perPage: perPage))
    }

    public func create(
        csr: String,
        hostnames: [String],
        requestType: CloudflareContracts43.Certificates.Request.Create.RequestType,
        requestedValidity: Int64? = nil,
        zoneId: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2 {
        try await self.contract.certificates.create(
            CloudflareContracts43.Certificates.Request.Create(csr: csr, hostnames: hostnames, requestType: requestType, requestedValidity: requestedValidity, zoneId: zoneId)
        )
    }
}

extension Cloudflare.Path {
    public struct Cws: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path {
    public var cws: Cloudflare.Path.Cws { .init(contract: contract) }
}

extension Cloudflare.Path.Cws {
    public struct Categories: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Cws {
    public var categories: Cloudflare.Path.Cws.Categories { .init(contract: contract) }
}

extension Cloudflare.Path.Cws.Categories {
    public struct Apis: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Cws.Categories {
    public var apis: Cloudflare.Path.Cws.Categories.Apis { .init(contract: contract) }
}

extension Cloudflare.Path.Cws.Categories.Apis {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        application: String? = nil,
        name: String? = nil,
        variants: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseCategoryName {
        try await self.contract.cws.categories.apis.list(
            CloudflareContracts43.Cws.Categories.Apis.Request.ListQuery(cursor: cursor, perPage: perPage, application: application, name: name, variants: variants)
        )
    }
}

extension Cloudflare.Path.Cws.Categories {
    public struct Applications: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Cws.Categories {
    public var applications: Cloudflare.Path.Cws.Categories.Applications { .init(contract: contract) }
}

extension Cloudflare.Path.Cws.Categories.Applications {
    public func list(cursor: String? = nil, perPage: Int64? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseCategoryApplication {
        try await self.contract.cws.categories.applications.list(CloudflareContracts43.Cws.Categories.Applications.Request.ListQuery(cursor: cursor, perPage: perPage, name: name))
    }
}

extension Cloudflare.Path.Cws.Categories {
    public struct Operations: Sendable {
        package let contract: CloudflareContracts.API
    }
}

extension Cloudflare.Path.Cws.Categories {
    public var operations: Cloudflare.Path.Cws.Categories.Operations { .init(contract: contract) }
}

extension Cloudflare.Path.Cws.Categories.Operations {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        application: String? = nil,
        api: String? = nil,
        name: String? = nil,
        variants: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseCategoryName {
        try await self.contract.cws.categories.operations.list(
            CloudflareContracts43.Cws.Categories.Operations.Request.ListQuery(cursor: cursor, perPage: perPage, application: application, api: api, name: name, variants: variants)
        )
    }
}

extension Cloudflare.Path.Cws.Categories {
    public struct ApplicationKey: Sendable {
        package let contract: CloudflareContracts.API
        package let applicationKey: String
    }
}

extension Cloudflare.Path.Cws.Categories {
    public func applicationKey(_ applicationKey: String) -> Cloudflare.Path.Cws.Categories.ApplicationKey { .init(contract: contract, applicationKey: applicationKey) }
}

extension Cloudflare.Path.Cws.Categories.ApplicationKey {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let applicationKey: String
    }
}

extension Cloudflare.Path.Cws.Categories.ApplicationKey {
    public var versions: Cloudflare.Path.Cws.Categories.ApplicationKey.Versions { .init(contract: contract, applicationKey: applicationKey) }
}

extension Cloudflare.Path.Cws.Categories.ApplicationKey.Versions {
    public func list(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseCategoryVersionSummary {
        try await self.contract.cws.categories.applications.versions.list(
            applicationKey: self.applicationKey,
            CloudflareContracts43.Cws.Categories.Applications.Versions.Request.ListQuery(cursor: cursor, perPage: perPage)
        )
    }
}
