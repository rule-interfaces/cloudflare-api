public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection4
            func get(accountId: String, operationId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse2
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Operations: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/operations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection4.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection4.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/operations"
        \.operationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pacfiles: Pacfiles.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection10
            func create(accountId: String, _ request: CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse7
            func get(accountId: String, pacfileId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse7
            func replace(
                accountId: String,
                pacfileId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse7
            func delete(accountId: String, pacfileId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayEmptyResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/pacfiles"
        HTTP.Query.form(CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection10.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection10.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/pacfiles"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse7.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse7.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/pacfiles"
        \.pacfileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse7.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse7.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/pacfiles"
        \.pacfileId
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Pacfiles.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse7.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse7.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "gateway/pacfiles"
        \.pacfileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contents: String
        public var name: String
        public var description: String?
        public var slug: String?

        public init(contents: String, name: String, description: String? = nil, slug: String? = nil) {
            self.contents = contents
            self.name = name
            self.description = description
            self.slug = slug
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Pacfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var contents: String
        public var description: String
        public var name: String

        public init(contents: String, description: String, name: String) {
            self.contents = contents
            self.description = description
            self.name = name
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, profileId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayReferencesResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Profiles.References: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Profiles.References.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/profiles"
        \.profileId
        "references"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayReferencesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayReferencesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
