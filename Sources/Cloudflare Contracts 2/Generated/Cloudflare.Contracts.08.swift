public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> [Cloudflare.Members]
            func create(
                accountId: String,
                groupId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.Members
            func delete(accountId: String, groupId: String, memberId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/-/groups"
        \.groupId
        "members"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/-/groups"
        \.groupId
        "members"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/-/groups"
        \.groupId
        "members"
        \.memberId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteGroupDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteGroupDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountTag")
        public var accountTag: String?

        public init(accountId: String? = nil, accountTag: String? = nil) {
            self.accountId = accountId
            self.accountTag = accountTag
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var members: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Members { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> [Cloudflare.GetGroupListReply]
            func create(
                accountId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetGroupListReply
            func get(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Reply.Get
            func replace(
                accountId: String,
                groupId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetGroupListReply
            func delete(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteGroupDeleteReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/-/groups"
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/-/groups"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/-/groups"
        \.groupId
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/-/groups"
        \.groupId
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Request.Replace.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/-/groups"
        \.groupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteGroupDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteGroupDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String

        public init(description: String, name: String) {
            self.description = description
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String

        public init(description: String, name: String) {
            self.description = description
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var members: [Cloudflare.Members]
        public var name: String
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uuid: String

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            members: [Cloudflare.Members],
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uuid: String
        ) {
            self.createdAt = createdAt
            self.description = description
            self.members = members
            self.name = name
            self.updatedAt = updatedAt
            self.uuid = uuid
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Empty: Empty.Interface, Sendable {
        public protocol Interface {
            var groups: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty.Groups { get }
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Empty: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostDatasetCreateReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset/create"
        HTTP.Body.json(CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create.Request.Create.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("isPublic")
        public var isPublic: Bool
        public var name: String

        public init(isPublic: Bool, name: String) {
            self.isPublic = isPublic
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, datasetId: String, eventId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetEventListGetReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Events: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Dataset.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/dataset"
        \.datasetId
        "events"
        \.eventId
    }
}
