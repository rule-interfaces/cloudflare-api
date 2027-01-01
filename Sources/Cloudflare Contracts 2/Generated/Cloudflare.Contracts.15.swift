public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Raw: Raw.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, datasetId: String, eventId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetEventRawReadDSReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Raw: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Raw.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/datasets"
        \.datasetId
        "events"
        \.eventId
        "raw"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var raw: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Raw { get }
            func delete(
                accountId: String,
                datasetId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Double
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/datasets"
        \.datasetId
        "events"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Request.DeleteQuery.self).minimum(1, "eventIds") { $0.eventIds.count }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("eventIds")
        public var eventIds: [String]

        public init(eventIds: [String]) {
            self.eventIds = eventIds
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var populate: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Populate { get }
            var preferences: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Preferences { get }
            var events: CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets.Events { get }
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Datasets: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ById: ById.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply
            func update(
                accountId: String,
                categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply
            func updateCategoryId(
                accountId: String,
                categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Request.UpdateCategoryId
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetCategoryListReply
            func delete(accountId: String, categoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.DeleteLegacyCategoryDeleteReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/event-categories/by-id"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/event-categories/by-id"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Request.Update.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.UpdateCategoryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/event-categories/by-id"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Request.UpdateCategoryId.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/event-categories/by-id"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("killChain")
        public var killChain: Int64?
        @Named("mitreAttack")
        public var mitreAttack: [String]?
        @Named("mitreCapec")
        public var mitreCapec: [String]?
        public var name: String?
        public var shortname: String?

        public init(killChain: Int64? = nil, mitreAttack: [String]? = nil, mitreCapec: [String]? = nil, name: String? = nil, shortname: String? = nil) {
            self.killChain = killChain
            self.mitreAttack = mitreAttack
            self.mitreCapec = mitreCapec
            self.name = name
            self.shortname = shortname
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCategoryId: Hashable, Sendable, JSON.Coded {
        @Named("killChain")
        public var killChain: Int64?
        @Named("mitreAttack")
        public var mitreAttack: [String]?
        @Named("mitreCapec")
        public var mitreCapec: [String]?
        public var name: String?
        public var shortname: String?

        public init(killChain: Int64? = nil, mitreAttack: [String]? = nil, mitreCapec: [String]? = nil, name: String? = nil, shortname: String? = nil) {
            self.killChain = killChain
            self.mitreAttack = mitreAttack
            self.mitreCapec = mitreCapec
            self.name = name
            self.shortname = shortname
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventCategories: EventCategories.Interface, Sendable {
        public protocol Interface {
            var byId: CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories.ById { get }
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventCategories: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventTag: EventTag.Interface, Sendable {
        public protocol Interface {
            func delete(
                accountId: String,
                eventId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Request.Delete
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteEventTagDeleteReply
            func create(
                accountId: String,
                eventId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteEventTagDeleteReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/event_tag"
        \.eventId
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteEventTagDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteEventTagDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/event_tag"
        \.eventId
        "create"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteEventTagDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteEventTagDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var tags: [String]

        public init(tags: [String]) {
            self.tags = tags
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.EventTag.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tags: [String]

        public init(tags: [String]) {
            self.tags = tags
        }
    }
}
