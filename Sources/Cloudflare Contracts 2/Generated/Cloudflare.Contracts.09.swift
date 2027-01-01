public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_8
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                datasetId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Reply.Create
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicatorTypes/create"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("indicatorType")
        public var indicatorType: String
        public var description: String?

        public init(indicatorType: String, description: String? = nil) {
            self.indicatorType = indicatorType
            self.description = description
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("durableObjectId")
        public var durableObjectId: String
        @Named("indicatorType")
        public var indicatorType: String
        public var message: String

        public init(durableObjectId: String, indicatorType: String, message: String) {
            self.durableObjectId = durableObjectId
            self.indicatorType = indicatorType
            self.message = message
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IndicatorTypes: IndicatorTypes.Interface, Sendable {
        public protocol Interface {
            var create: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes.Create { get }
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.IndicatorTypes: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                datasetId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Request.Create
            ) async throws(Cloudflare.Failure) -> Double
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators/bulk"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var indicators: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Request.Create.Indicators]
        @Named("autoCreateType")
        public var autoCreateType: Bool?

        public init(indicators: [CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Request.Create.Indicators], autoCreateType: Bool? = nil) {
            self.indicators = indicators
            self.autoCreateType = autoCreateType
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Bulk.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indicators: Hashable, Sendable, JSON.Coded {
        @Named("indicatorType")
        public var indicatorType: String
        public var value: String
        @Named("autoCreateType")
        public var autoCreateType: Bool?
        @Named("relatedEvents")
        public var relatedEvents: [Cloudflare.RelatedEvents2]?
        public var tags: [Cloudflare.Tags2]?
        public var tlp: String?

        public init(indicatorType: String, value: String, autoCreateType: Bool? = nil, relatedEvents: [Cloudflare.RelatedEvents2]? = nil, tags: [Cloudflare.Tags2]? = nil, tlp: String? = nil) {
            self.indicatorType = indicatorType
            self.value = value
            self.autoCreateType = autoCreateType
            self.relatedEvents = relatedEvents
            self.tags = tags
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                datasetId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostIndicatorCreateReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators/create"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("indicatorType")
        public var indicatorType: String
        public var value: String
        @Named("autoCreateType")
        public var autoCreateType: Bool?
        @Named("relatedEvents")
        public var relatedEvents: [Cloudflare.RelatedEvents2]?
        public var tags: [Cloudflare.Tags2]?
        public var tlp: String?

        public init(indicatorType: String, value: String, autoCreateType: Bool? = nil, relatedEvents: [Cloudflare.RelatedEvents2]? = nil, tags: [Cloudflare.Tags2]? = nil, tlp: String? = nil) {
            self.indicatorType = indicatorType
            self.value = value
            self.autoCreateType = autoCreateType
            self.relatedEvents = relatedEvents
            self.tags = tags
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> [JSON]
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Tags: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Indicators.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "indicators/tags"
    }
}
