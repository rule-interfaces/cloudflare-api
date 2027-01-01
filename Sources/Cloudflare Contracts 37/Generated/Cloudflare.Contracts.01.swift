public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts37.Zones.CloudConnector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.CloudConnector.Rules.Reply.List
            func replace(zoneId: String, _ request: [Cloudflare.CloudConnectorRule]) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.CloudConnector.Rules.Reply.Replace
        }
    }
}

extension CloudflareContracts37.Zones.CloudConnector.Rules: HTTP.Interface {}

extension CloudflareContracts37.Zones.CloudConnector.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "cloud_connector/rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts37.Zones.CloudConnector.Rules.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts37.Zones.CloudConnector.Rules.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CloudConnector.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "cloud_connector/rules"
        HTTP.Body.json([Cloudflare.CloudConnectorRule].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts37.Zones.CloudConnector.Rules.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts37.Zones.CloudConnector.Rules.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CloudConnector.Rules {
    public enum Reply {}
}

extension CloudflareContracts37.Zones.CloudConnector.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts37.Zones.CloudConnector.Rules.Reply.List.Success
        public var result: [Cloudflare.CloudConnectorRule]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CloudConnectorRule]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts37.Zones.CloudConnector.Rules.Reply.List.Success,
            result: [Cloudflare.CloudConnectorRule]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts37.Zones.CloudConnector.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts37.Zones.CloudConnector.Rules.Reply.Replace.Success
        public var result: [Cloudflare.CloudConnectorRule]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.CloudConnectorRule]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts37.Zones.CloudConnector.Rules.Reply.Replace.Success,
            result: [Cloudflare.CloudConnectorRule]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts37.Zones.CloudConnector.Rules.Reply.List.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts37.Zones.CloudConnector.Rules.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts37.Zones.CloudConnector.Rules.Reply.Replace.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts37.Zones.CloudConnector.Rules.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudConnector: CloudConnector.Interface, Sendable {
        public protocol Interface {
            var rules: CloudflareContracts37.Zones.CloudConnector.Rules { get }
        }
    }
}

extension CloudflareContracts37.Zones.CloudConnector: HTTP.Interface {}

extension CloudflareContracts37.Zones.ContentUploadScan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseToggle
        }
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Disable: HTTP.Interface {}

extension CloudflareContracts37.Zones.ContentUploadScan.Disable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "content-upload-scan/disable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseToggle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseToggle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enable: Enable.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseToggle
        }
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Enable: HTTP.Interface {}

extension CloudflareContracts37.Zones.ContentUploadScan.Enable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "content-upload-scan/enable"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseToggle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseToggle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payloads: Payloads.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomScanCollection
            func create(
                zoneId: String,
                _ request: [CloudflareContracts37.Zones.ContentUploadScan.Payloads.Request.CreateBody]
            ) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomScanCollection
            func update(
                zoneId: String,
                expressionId: String,
                _ request: CloudflareContracts37.Zones.ContentUploadScan.Payloads.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomScanCollection
            func delete(zoneId: String, expressionId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseCustomScanCollection
        }
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Payloads: HTTP.Interface {}

extension CloudflareContracts37.Zones.ContentUploadScan.Payloads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "content-upload-scan/payloads"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomScanCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomScanCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Payloads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "content-upload-scan/payloads"
        HTTP.Body.json([CloudflareContracts37.Zones.ContentUploadScan.Payloads.Request.CreateBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomScanCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomScanCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Payloads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "content-upload-scan/payloads"
        \.expressionId
        HTTP.Body.json(CloudflareContracts37.Zones.ContentUploadScan.Payloads.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomScanCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomScanCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Payloads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "content-upload-scan/payloads"
        \.expressionId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseCustomScanCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseCustomScanCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Payloads {
    public enum Request {}
}

extension CloudflareContracts37.Zones.ContentUploadScan.Payloads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var payload: String

        public init(payload: String) {
            self.payload = payload
        }
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Payloads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var payload: String

        public init(payload: String) {
            self.payload = payload
        }
    }
}
