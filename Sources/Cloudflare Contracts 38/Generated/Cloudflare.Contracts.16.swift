public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts38.Zones.Logpush.Ownership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: CloudflareContracts38.Zones.Logpush.Ownership.Validate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateOwnershipResponse
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Ownership.Validate: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Ownership.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logpush/ownership/validate"
        HTTP.Body.json(CloudflareContracts38.Zones.Logpush.Ownership.Validate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateOwnershipResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateOwnershipResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush.Ownership.Validate {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Logpush.Ownership.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var ownershipChallenge: String

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>, ownershipChallenge: String) {
            self.destinationConf = destinationConf
            self.ownershipChallenge = ownershipChallenge
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Ownership.Validate.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden",
                "ownershipChallenge": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts38.Zones.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ownership: Ownership.Interface, Sendable {
        public protocol Interface {
            var validate: CloudflareContracts38.Zones.Logpush.Ownership.Validate { get }
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Logpush.Ownership.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LogpushGetOwnershipResponse
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Ownership: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Ownership.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logpush/ownership"
        HTTP.Body.json(CloudflareContracts38.Zones.Logpush.Ownership.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushGetOwnershipResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushGetOwnershipResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush.Ownership {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Logpush.Ownership.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Ownership.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exists: Exists.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushDestinationExistsResponse
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logpush/validate/destination/exists"
        HTTP.Body.json(CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushDestinationExistsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushDestinationExistsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destination: Destination.Interface, Sendable {
        public protocol Interface {
            var exists: CloudflareContracts38.Zones.Logpush.Validate.Destination.Exists { get }
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Logpush.Validate.Destination.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logpush/validate/destination"
        HTTP.Body.json(CloudflareContracts38.Zones.Logpush.Validate.Destination.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.destinationConf = destinationConf
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Destination.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Origin: Origin.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Logpush.Validate.Origin.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateResponse
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Origin: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Validate.Origin.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logpush/validate/origin"
        HTTP.Body.json(CloudflareContracts38.Zones.Logpush.Validate.Origin.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate.Origin {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Logpush.Validate.Origin.Request {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var logpullOptions: String?

        public init(logpullOptions: String? = nil) {
            self.logpullOptions = logpullOptions
        }
    }
}

extension CloudflareContracts38.Zones.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            var destination: CloudflareContracts38.Zones.Logpush.Validate.Destination { get }
            var origin: CloudflareContracts38.Zones.Logpush.Validate.Origin { get }
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Validate: HTTP.Interface {}

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logpush: Logpush.Interface, Sendable {
        public protocol Interface {
            var datasets: CloudflareContracts38.Zones.Logpush.Datasets { get }
            var edge: CloudflareContracts38.Zones.Logpush.Edge { get }
            var jobs: CloudflareContracts38.Zones.Logpush.Jobs { get }
            var ownership: CloudflareContracts38.Zones.Logpush.Ownership { get }
            var validate: CloudflareContracts38.Zones.Logpush.Validate { get }
        }
    }
}

extension CloudflareContracts38.Zones.Logpush: HTTP.Interface {}
