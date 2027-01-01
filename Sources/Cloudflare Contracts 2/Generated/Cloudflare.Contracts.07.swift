public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Countries: Countries.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> [CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.Reply.List]
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Countries: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/countries"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Countries {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.Reply.List.Result]
        public var success: String

        public init(result: [CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.Reply.List.Result], success: String) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Countries.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var alpha2: String
        public var alpha3: String
        public var name: String

        public init(alpha2: String, alpha3: String, name: String) {
            self.alpha2 = alpha2
            self.alpha3 = alpha3
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply.Create
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/create/bulk"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Request.Create.Data]
        @Named("datasetId")
        public var datasetId: String
        @Named("includeCreatedEvents")
        public var includeCreatedEvents: Bool?

        public init(data: [CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Request.Create.Data], datasetId: String, includeCreatedEvents: Bool? = nil) {
            self.data = data
            self.datasetId = datasetId
            self.includeCreatedEvents = includeCreatedEvents
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdEventsCount")
        public var createdEventsCount: Double
        @Named("createdTagsCount")
        public var createdTagsCount: Double
        @Named("errorCount")
        public var errorCount: Double
        @Named("queuedIndicatorsCount")
        public var queuedIndicatorsCount: Double
        @Named("createBulkEventsRequestId")
        public var createBulkEventsRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("createdEvents")
        public var createdEvents: [CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply.Create.CreatedEvents]?
        public var errors: [CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply.Create.Errors]?

        public init(
            createdEventsCount: Double,
            createdTagsCount: Double,
            errorCount: Double,
            queuedIndicatorsCount: Double,
            createBulkEventsRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdEvents: [CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply.Create.CreatedEvents]? = nil,
            errors: [CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply.Create.Errors]? = nil
        ) {
            self.createdEventsCount = createdEventsCount
            self.createdTagsCount = createdTagsCount
            self.errorCount = errorCount
            self.queuedIndicatorsCount = queuedIndicatorsCount
            self.createBulkEventsRequestId = createBulkEventsRequestId
            self.createdEvents = createdEvents
            self.errors = errors
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var event: String
        public var raw: Cloudflare.Raw
        public var tlp: String
        @Named("accountId")
        public var accountId: Int64?
        public var attacker: String?
        @Named("attackerCountry")
        public var attackerCountry: String?
        @Named("datasetAttributes")
        public var datasetAttributes: JSON?
        @Named("datasetId")
        public var datasetId: String?
        public var indicator: String?
        @Named("indicatorType")
        public var indicatorType: String?
        public var indicators: [Cloudflare.Indicators]?
        public var insight: String?
        public var tags: [String]?
        @Named("targetCountry")
        public var targetCountry: String?
        @Named("targetIndustry")
        public var targetIndustry: String?

        public init(
            category: String,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            event: String,
            raw: Cloudflare.Raw,
            tlp: String,
            accountId: Int64? = nil,
            attacker: String? = nil,
            attackerCountry: String? = nil,
            datasetAttributes: JSON? = nil,
            datasetId: String? = nil,
            indicator: String? = nil,
            indicatorType: String? = nil,
            indicators: [Cloudflare.Indicators]? = nil,
            insight: String? = nil,
            tags: [String]? = nil,
            targetCountry: String? = nil,
            targetIndustry: String? = nil
        ) {
            self.category = category
            self.date = date
            self.event = event
            self.raw = raw
            self.tlp = tlp
            self.accountId = accountId
            self.attacker = attacker
            self.attackerCountry = attackerCountry
            self.datasetAttributes = datasetAttributes
            self.datasetId = datasetId
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.indicators = indicators
            self.insight = insight
            self.tags = tags
            self.targetCountry = targetCountry
            self.targetIndustry = targetIndustry
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedEvents: Hashable, Sendable, JSON.Coded {
        @Named("eventIndex")
        public var eventIndex: Double
        @Named("shardId")
        public var shardId: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(eventIndex: Double, shardId: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.eventIndex = eventIndex
            self.shardId = shardId
            self.uuid = uuid
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var error: String
        @Named("eventIndex")
        public var eventIndex: Double

        public init(error: String, eventIndex: Double) {
            self.error = error
            self.eventIndex = eventIndex
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Bulk { get }
            func create(accountId: String, _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/create"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var event: String
        public var raw: Cloudflare.Raw
        public var tlp: String
        @Named("accountId")
        public var accountId: Int64?
        public var attacker: String?
        @Named("attackerCountry")
        public var attackerCountry: String?
        @Named("datasetAttributes")
        public var datasetAttributes: JSON?
        @Named("datasetId")
        public var datasetId: String?
        public var indicator: String?
        @Named("indicatorType")
        public var indicatorType: String?
        public var indicators: [Cloudflare.Indicators]?
        public var insight: String?
        public var source: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source?
        public var tags: [String]?
        @Named("targetCountry")
        public var targetCountry: String?
        @Named("targetIndustry")
        public var targetIndustry: String?

        public init(
            category: String,
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            event: String,
            raw: Cloudflare.Raw,
            tlp: String,
            accountId: Int64? = nil,
            attacker: String? = nil,
            attackerCountry: String? = nil,
            datasetAttributes: JSON? = nil,
            datasetId: String? = nil,
            indicator: String? = nil,
            indicatorType: String? = nil,
            indicators: [Cloudflare.Indicators]? = nil,
            insight: String? = nil,
            source: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source? = nil,
            tags: [String]? = nil,
            targetCountry: String? = nil,
            targetIndustry: String? = nil
        ) {
            self.category = category
            self.date = date
            self.event = event
            self.raw = raw
            self.tlp = tlp
            self.accountId = accountId
            self.attacker = attacker
            self.attackerCountry = attackerCountry
            self.datasetAttributes = datasetAttributes
            self.datasetId = datasetId
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.indicators = indicators
            self.insight = insight
            self.source = source
            self.tags = tags
            self.targetCountry = targetCountry
            self.targetIndustry = targetIndustry
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source.ResourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source.System {
    public var description: String { rawValue }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source {
    public enum ResourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case article
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source {
    public enum System: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threatSignals = "threat-signals"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("resourceType")
        public let resourceType: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source.ResourceType
        public let system: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source.System
        public var title: String?

        public init(resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, title: String? = nil) {
            self.resourceId = resourceId
            self.title = title
            self.resourceType = .article
            self.system = .threatSignals
        }

        private init(
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resourceType: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source.ResourceType,
            system: CloudflareContracts2.Accounts.CloudforceOne.Events.Create.Request.Create.Source.System,
            title: String?
        ) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.system = system
            self.title = title
        }
    }
}
