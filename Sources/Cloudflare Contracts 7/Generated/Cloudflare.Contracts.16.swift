public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts7.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RedundancyGroups: RedundancyGroups.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicRedundancyGroupsCollectionResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.RedundancyGroups.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicRedundancyGroupSingleResponse
            func get(accountId: String, redundancyGroupId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicRedundancyGroupWithMembersResponse
            func replace(
                accountId: String,
                redundancyGroupId: String,
                _ request: CloudflareContracts7.Accounts.Magic.RedundancyGroups.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicRedundancyGroupSingleResponse
            func delete(accountId: String, redundancyGroupId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicDeleteRedundancyGroupResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/redundancy_groups"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicRedundancyGroupsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicRedundancyGroupsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/redundancy_groups"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.RedundancyGroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicRedundancyGroupSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicRedundancyGroupSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups.GetAccountIdRedundancyGroupId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/redundancy_groups"
        \.redundancyGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicRedundancyGroupWithMembersResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicRedundancyGroupWithMembersResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/redundancy_groups"
        \.redundancyGroupId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.RedundancyGroups.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicRedundancyGroupSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicRedundancyGroupSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/redundancy_groups"
        \.redundancyGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicDeleteRedundancyGroupResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicDeleteRedundancyGroupResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var members: [Cloudflare.MagicRedundancyMemberRequest]?

        public init(name: String, description: String? = nil, members: [Cloudflare.MagicRedundancyMemberRequest]? = nil) {
            self.name = name
            self.description = description
            self.members = members
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.RedundancyGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var members: [Cloudflare.MagicRedundancyMemberRequest]?

        public init(name: String, description: String? = nil, members: [Cloudflare.MagicRedundancyMemberRequest]? = nil) {
            self.name = name
            self.description = description
            self.members = members
        }
    }
}
