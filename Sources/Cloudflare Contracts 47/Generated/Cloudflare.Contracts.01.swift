public import Cloudflare_Contracts_1
public import Cloudflare_Contracts_2
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts47.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Access: Access.Interface, Sendable {
        public protocol Interface {
            var aiControls: CloudflareContracts1.Accounts.Access.AiControls { get }
            var apps: CloudflareContracts1.Accounts.Access.Apps { get }
            var authenticatorDeviceAaguids: CloudflareContracts1.Accounts.Access.AuthenticatorDeviceAaguids { get }
            var bookmarks: CloudflareContracts1.Accounts.Access.Bookmarks { get }
            var certificates: CloudflareContracts1.Accounts.Access.Certificates { get }
            var customPages: CloudflareContracts1.Accounts.Access.CustomPages { get }
            var gatewayCa: CloudflareContracts1.Accounts.Access.GatewayCa { get }
            var groups: CloudflareContracts1.Accounts.Access.Groups { get }
            var identityProviders: CloudflareContracts1.Accounts.Access.IdentityProviders { get }
            var idpFederationGrants: CloudflareContracts1.Accounts.Access.IdpFederationGrants { get }
            var keys: CloudflareContracts1.Accounts.Access.Keys { get }
            var logs: CloudflareContracts1.Accounts.Access.Logs { get }
            var organizations: CloudflareContracts1.Accounts.Access.Organizations { get }
            var policies: CloudflareContracts1.Accounts.Access.Policies { get }
            var policyTests: CloudflareContracts1.Accounts.Access.PolicyTests { get }
            var samlCertificates: CloudflareContracts2.Accounts.Access.SamlCertificates { get }
            var seats: CloudflareContracts2.Accounts.Access.Seats { get }
            var serviceTokens: CloudflareContracts2.Accounts.Access.ServiceTokens { get }
            var tags: CloudflareContracts2.Accounts.Access.Tags { get }
            var userPopulations: CloudflareContracts2.Accounts.Access.UserPopulations { get }
            var users: CloudflareContracts2.Accounts.Access.Users { get }
        }
    }
}

extension CloudflareContracts47.Accounts.Access: HTTP.Interface {}

extension CloudflareContracts47.Accounts.Access {
    public typealias AiControls = CloudflareContracts1.Accounts.Access.AiControls
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Apps = CloudflareContracts1.Accounts.Access.Apps
}

extension CloudflareContracts47.Accounts.Access {
    public typealias AuthenticatorDeviceAaguids = CloudflareContracts1.Accounts.Access.AuthenticatorDeviceAaguids
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Bookmarks = CloudflareContracts1.Accounts.Access.Bookmarks
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Certificates = CloudflareContracts1.Accounts.Access.Certificates
}

extension CloudflareContracts47.Accounts.Access {
    public typealias CustomPages = CloudflareContracts1.Accounts.Access.CustomPages
}

extension CloudflareContracts47.Accounts.Access {
    public typealias GatewayCa = CloudflareContracts1.Accounts.Access.GatewayCa
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Groups = CloudflareContracts1.Accounts.Access.Groups
}

extension CloudflareContracts47.Accounts.Access {
    public typealias IdentityProviders = CloudflareContracts1.Accounts.Access.IdentityProviders
}

extension CloudflareContracts47.Accounts.Access {
    public typealias IdpFederationGrants = CloudflareContracts1.Accounts.Access.IdpFederationGrants
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Keys = CloudflareContracts1.Accounts.Access.Keys
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Logs = CloudflareContracts1.Accounts.Access.Logs
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Organizations = CloudflareContracts1.Accounts.Access.Organizations
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Policies = CloudflareContracts1.Accounts.Access.Policies
}

extension CloudflareContracts47.Accounts.Access {
    public typealias PolicyTests = CloudflareContracts1.Accounts.Access.PolicyTests
}

extension CloudflareContracts47.Accounts.Access {
    public typealias SamlCertificates = CloudflareContracts2.Accounts.Access.SamlCertificates
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Seats = CloudflareContracts2.Accounts.Access.Seats
}

extension CloudflareContracts47.Accounts.Access {
    public typealias ServiceTokens = CloudflareContracts2.Accounts.Access.ServiceTokens
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Tags = CloudflareContracts2.Accounts.Access.Tags
}

extension CloudflareContracts47.Accounts.Access {
    public typealias UserPopulations = CloudflareContracts2.Accounts.Access.UserPopulations
}

extension CloudflareContracts47.Accounts.Access {
    public typealias Users = CloudflareContracts2.Accounts.Access.Users
}

extension CloudflareContracts47.Accounts.CloudforceOne {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Banner: Banner.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, configId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetGetBannersReply
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Banner: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Banner.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/banner"
        \.configId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetGetBannersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetGetBannersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Binary: Binary.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Binary.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Binary.Reply.Create
            func get(accountId: String, hash: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/binary"
        HTTP.Body.multipart(CloudflareContracts47.Accounts.CloudforceOne.Binary.Request.Create.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/binary"
        \.hash
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contentType: String
        public var md5: String
        public var sha1: String
        public var sha256: String

        public init(contentType: String, md5: String, sha1: String, sha256: String) {
            self.contentType = contentType
            self.md5 = md5
            self.sha1 = sha1
            self.sha256 = sha256
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Binary.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
