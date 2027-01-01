public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts18.Accounts.Dex.Commands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply.Get
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Quota: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Commands.Quota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/commands/quota"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Quota {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: Cloudflare.DigitalExperienceMonitoringGetCommandsQuotaResponse?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.ResultInfo? = nil,
            result: Cloudflare.DigitalExperienceMonitoringGetCommandsQuotaResponse? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply.Get.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: Cloudflare.DigitalExperienceMonitoringGetCommandsQuotaResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.Commands.Quota.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downloads: Downloads.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                commandId: String,
                filename: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts18.Accounts.Dex.Commands.Downloads.Reply.GetHeaders, [Byte]>
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Downloads: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Commands.Downloads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/commands"
        \.commandId
        "downloads"
        \.filename
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/zip"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts18.Accounts.Dex.Commands.Downloads.Reply.GetHeaders>, HTTP.Reply.Octets>,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts18.Accounts.Dex.Commands.Downloads.Reply.GetHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "zip")),
            or: Cloudflare.Failure.refusal
        )
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Downloads {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Commands.Downloads.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var acceptRanges: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLength: Int64?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            acceptRanges: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLength: Int64? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.acceptRanges = acceptRanges
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLength = contentLength
            self.eTag = eTag
            self.lastModified = lastModified
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Downloads.Reply.GetHeaders {
    public static var names: [String] { ["Accept-Ranges", "Content-Disposition", "Content-Encoding", "Content-Length", "ETag", "Last-Modified"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acceptRanges: values.acceptRanges,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLength: values.contentLength,
            eTag: values.eTag,
            lastModified: values.lastModified
        )
    }

    public var values: Values {
        .init(acceptRanges: acceptRanges, contentDisposition: contentDisposition, contentEncoding: contentEncoding, contentLength: contentLength, eTag: eTag, lastModified: lastModified)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Downloads.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Ranges")
        public var acceptRanges: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            acceptRanges: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLength: Int64? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.acceptRanges = acceptRanges
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLength = contentLength
            self.eTag = eTag
            self.lastModified = lastModified
        }
    }
}

extension CloudflareContracts18.Accounts.Dex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commands: Commands.Interface, Sendable {
        public protocol Interface {
            var devices: CloudflareContracts18.Accounts.Dex.Commands.Devices { get }
            var quota: CloudflareContracts18.Accounts.Dex.Commands.Quota { get }
            var downloads: CloudflareContracts18.Accounts.Dex.Commands.Downloads { get }
            func get(accountId: String, _ query: CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Commands.Reply.Get
            func create(
                accountId: String,
                _ request: CloudflareContracts18.Accounts.Dex.Commands.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Dex.Commands.Reply.Create
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands: HTTP.Interface {}

extension CloudflareContracts18.Accounts.Dex.Commands.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "dex/commands"
        HTTP.Query.form(CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Commands.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Commands.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "dex/commands"
        HTTP.Body.json(CloudflareContracts18.Accounts.Dex.Commands.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts18.Accounts.Dex.Commands.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts18.Accounts.Dex.Commands.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands {
    public enum Request {}
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64
        public var perPage: Int64
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deviceId: String?
        public var userEmail: String?
        public var commandType: CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.CommandType?
        public var status: CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.Status?

        public init(
            page: Int64,
            perPage: Int64,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deviceId: String? = nil,
            userEmail: String? = nil,
            commandType: CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.CommandType? = nil,
            status: CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.Status? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.from = from
            self.to = to
            self.deviceId = deviceId
            self.userEmail = userEmail
            self.commandType = commandType
            self.status = status
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var commands: [CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands]

        public init(commands: [CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands]) {
            self.commands = commands
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands {
    public enum Reply {}
}

extension CloudflareContracts18.Accounts.Dex.Commands.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Commands.Reply.Get.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: Cloudflare.DigitalExperienceMonitoringGetCommandsResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: Cloudflare.DigitalExperienceMonitoringGetCommandsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Commands.Reply.Get.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: Cloudflare.DigitalExperienceMonitoringGetCommandsResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts18.Accounts.Dex.Commands.Reply.Create.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: Cloudflare.DigitalExperienceMonitoringPostCommandsResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: Cloudflare.DigitalExperienceMonitoringPostCommandsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts18.Accounts.Dex.Commands.Reply.Create.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: Cloudflare.DigitalExperienceMonitoringPostCommandsResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.CommandType {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery {
    public enum CommandType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pcap
        case speedTest = "speed-test"
        case warpDiag = "warp-diag"
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pendingExec = "PENDING_EXEC"
        case pendingUpload = "PENDING_UPLOAD"
        case success = "SUCCESS"
        case failed = "FAILED"
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Reply.Get.Success {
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

extension CloudflareContracts18.Accounts.Dex.Commands.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.SpeedTestArgs.Interfaces {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "tunnel": .tunnel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .tunnel: "tunnel"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.SpeedTestArgs {
    public enum Interfaces: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case tunnel
        case other(String)
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .warpDiagArgs(try CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.WarpDiagArgs.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .pcapArgs(try CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.PcapArgs.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .speedTestArgs(try CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.SpeedTestArgs.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .warpDiagArgs(let value): try CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.WarpDiagArgs.coder.json(value)
                case .pcapArgs(let value): try CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.PcapArgs.coder.json(value)
                case .speedTestArgs(let value): try CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.SpeedTestArgs.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarpDiagArgs: Hashable, Sendable, JSON.Coded {
        @Named("test-all-routes")
        public var testAllRoutes: Bool?

        public init(testAllRoutes: Bool? = nil) {
            self.testAllRoutes = testAllRoutes
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PcapArgs: Hashable, Sendable, JSON.Coded {
        @Named("max-file-size-mb")
        public var maxFileSizeMb: Int64?
        @Named("packet-size-bytes")
        public var packetSizeBytes: Int64?
        @Named("time-limit-min")
        public var timeLimitMin: Int64?

        public init(maxFileSizeMb: Int64? = nil, packetSizeBytes: Int64? = nil, timeLimitMin: Int64? = nil) {
            self.maxFileSizeMb = maxFileSizeMb
            self.packetSizeBytes = packetSizeBytes
            self.timeLimitMin = timeLimitMin
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedTestArgs: Hashable, Sendable, JSON.Coded {
        public var interfaces: [CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.SpeedTestArgs.Interfaces]?

        public init(interfaces: [CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.SpeedTestArgs.Interfaces]? = nil) {
            self.interfaces = interfaces
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pcap": .pcap
            case "speed-test": .speedTest
            case "warp-diag": .warpDiag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pcap: "pcap"
        case .speedTest: "speed-test"
        case .warpDiag: "warp-diag"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case warpDiagArgs(CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.WarpDiagArgs)
        indirect case pcapArgs(CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.PcapArgs)
        indirect case speedTestArgs(CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args.SpeedTestArgs)
        case other(JSON)
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pcap
        case speedTest
        case warpDiag
        case other(String)
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var deviceId: String
        public var type: CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.TypeValue
        public var userEmail: String
        public var args: CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args?
        public var registrationId: String?

        public init(
            deviceId: String,
            type: CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.TypeValue,
            userEmail: String,
            args: CloudflareContracts18.Accounts.Dex.Commands.Request.Create.Commands.Args? = nil,
            registrationId: String? = nil
        ) {
            self.deviceId = deviceId
            self.type = type
            self.userEmail = userEmail
            self.args = args
            self.registrationId = registrationId
        }
    }
}

extension CloudflareContracts18.Accounts.Dex.Commands.Reply.Create.Success {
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

extension CloudflareContracts18.Accounts.Dex.Commands.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
