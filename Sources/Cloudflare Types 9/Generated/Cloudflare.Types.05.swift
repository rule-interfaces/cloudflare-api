public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayRuleSettings: Hashable, Sendable, JSON.Coded {
        public var addHeaders: [String: [String]]?
        public var allowChildBypass: Bool?
        public var bisoAdminControls: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls?
        public var blockPage: Cloudflare.ZeroTrustGatewayRuleSettings.BlockPage?
        public var blockPageEnabled: Bool?
        public var blockReason: String?
        public var bypassParentRule: Bool?
        public var checkSession: Cloudflare.ZeroTrustGatewayRuleSettings.CheckSession?
        public var deleteHeaders: [String]?
        public var dnsResolvers: Cloudflare.ZeroTrustGatewayRuleSettings.DnsResolvers?
        public var egress: Cloudflare.ZeroTrustGatewayRuleSettings.Egress?
        public var forensicCopy: Cloudflare.ForensicCopy?
        public var forward: Cloudflare.ZeroTrustGatewayRuleSettings.Forward?
        public var ignoreCnameCategoryMatches: Bool?
        public var insecureDisableDnssecValidation: Bool?
        public var ipCategories: Bool?
        public var ipIndicatorFeeds: Bool?
        public var l4override: Cloudflare.ZeroTrustGatewayRuleSettings.L4override?
        public var notificationSettings: Cloudflare.ZeroTrustGatewayRuleSettings.NotificationSettings?
        public var overrideHost: String?
        public var overrideIps: [String]?
        public var payloadLog: Cloudflare.ForensicCopy?
        public var quarantine: Cloudflare.ZeroTrustGatewayRuleSettings.Quarantine?
        public var redirect: Cloudflare.ZeroTrustGatewayRuleSettings.Redirect?
        public var resolveDnsInternally: Cloudflare.ZeroTrustGatewayRuleSettings.ResolveDnsInternally?
        public var resolveDnsThroughCloudflare: Bool?
        public var setHeaders: [String: [String]]?
        public var untrustedCert: Cloudflare.ZeroTrustGatewayRuleSettings.UntrustedCert?

        @inline(never)
        public init(
            addHeaders: [String: [String]]? = nil,
            allowChildBypass: Bool? = nil,
            bisoAdminControls: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls? = nil,
            blockPage: Cloudflare.ZeroTrustGatewayRuleSettings.BlockPage? = nil,
            blockPageEnabled: Bool? = nil,
            blockReason: String? = nil,
            bypassParentRule: Bool? = nil,
            checkSession: Cloudflare.ZeroTrustGatewayRuleSettings.CheckSession? = nil,
            deleteHeaders: [String]? = nil,
            dnsResolvers: Cloudflare.ZeroTrustGatewayRuleSettings.DnsResolvers? = nil,
            egress: Cloudflare.ZeroTrustGatewayRuleSettings.Egress? = nil,
            forensicCopy: Cloudflare.ForensicCopy? = nil,
            forward: Cloudflare.ZeroTrustGatewayRuleSettings.Forward? = nil,
            ignoreCnameCategoryMatches: Bool? = nil,
            insecureDisableDnssecValidation: Bool? = nil,
            ipCategories: Bool? = nil,
            ipIndicatorFeeds: Bool? = nil,
            l4override: Cloudflare.ZeroTrustGatewayRuleSettings.L4override? = nil,
            notificationSettings: Cloudflare.ZeroTrustGatewayRuleSettings.NotificationSettings? = nil,
            overrideHost: String? = nil,
            overrideIps: [String]? = nil,
            payloadLog: Cloudflare.ForensicCopy? = nil,
            quarantine: Cloudflare.ZeroTrustGatewayRuleSettings.Quarantine? = nil,
            redirect: Cloudflare.ZeroTrustGatewayRuleSettings.Redirect? = nil,
            resolveDnsInternally: Cloudflare.ZeroTrustGatewayRuleSettings.ResolveDnsInternally? = nil,
            resolveDnsThroughCloudflare: Bool? = nil,
            setHeaders: [String: [String]]? = nil,
            untrustedCert: Cloudflare.ZeroTrustGatewayRuleSettings.UntrustedCert? = nil
        ) {
            self.addHeaders = addHeaders
            self.allowChildBypass = allowChildBypass
            self.bisoAdminControls = bisoAdminControls
            self.blockPage = blockPage
            self.blockPageEnabled = blockPageEnabled
            self.blockReason = blockReason
            self.bypassParentRule = bypassParentRule
            self.checkSession = checkSession
            self.deleteHeaders = deleteHeaders
            self.dnsResolvers = dnsResolvers
            self.egress = egress
            self.forensicCopy = forensicCopy
            self.forward = forward
            self.ignoreCnameCategoryMatches = ignoreCnameCategoryMatches
            self.insecureDisableDnssecValidation = insecureDisableDnssecValidation
            self.ipCategories = ipCategories
            self.ipIndicatorFeeds = ipIndicatorFeeds
            self.l4override = l4override
            self.notificationSettings = notificationSettings
            self.overrideHost = overrideHost
            self.overrideIps = overrideIps
            self.payloadLog = payloadLog
            self.quarantine = quarantine
            self.redirect = redirect
            self.resolveDnsInternally = resolveDnsInternally
            self.resolveDnsThroughCloudflare = resolveDnsThroughCloudflare
            self.setHeaders = setHeaders
            self.untrustedCert = untrustedCert
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Copy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "remote_only": .remoteOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .remoteOnly: "remote_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Download {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "remote_only": .remoteOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .remoteOnly: "remote_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Keyboard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "enable_read_only_actions": .enableReadOnlyActions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .enableReadOnlyActions: "enable_read_only_actions"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Paste {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "remote_only": .remoteOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .remoteOnly: "remote_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Printing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Upload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "v1": .v1
            case "v2": .v2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v1: "v1"
        case .v2: "v2"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls {
    public enum Copy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case remoteOnly
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls {
    public enum Download: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case remoteOnly
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls {
    public enum Keyboard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case enableReadOnlyActions
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls {
    public enum Paste: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case remoteOnly
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls {
    public enum Printing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls {
    public enum Upload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1
        case v2
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.Quarantine.FileTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exe": .exe
            case "pdf": .pdf
            case "doc": .doc
            case "docm": .docm
            case "docx": .docx
            case "rtf": .rtf
            case "ppt": .ppt
            case "pptx": .pptx
            case "xls": .xls
            case "xlsm": .xlsm
            case "xlsx": .xlsx
            case "zip": .zip
            case "rar": .rar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exe: "exe"
        case .pdf: "pdf"
        case .doc: "doc"
        case .docm: "docm"
        case .docx: "docx"
        case .rtf: "rtf"
        case .ppt: "ppt"
        case .pptx: "pptx"
        case .xls: "xls"
        case .xlsm: "xlsm"
        case .xlsx: "xlsx"
        case .zip: "zip"
        case .rar: "rar"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.Quarantine {
    public enum FileTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exe
        case pdf
        case doc
        case docm
        case docx
        case rtf
        case ppt
        case pptx
        case xls
        case xlsm
        case xlsx
        case zip
        case rar
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.ResolveDnsInternally.Fallback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "public_dns": .publicDns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .publicDns: "public_dns"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.ResolveDnsInternally {
    public enum Fallback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case publicDns
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.UntrustedCert.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass_through": .passThrough
            case "block": .block
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .passThrough: "pass_through"
        case .block: "block"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings.UntrustedCert {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passThrough
        case block
        case error
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BisoAdminControls: Hashable, Sendable, JSON.Coded {
        public var copy: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Copy?
        public var dcp: Bool?
        public var dd: Bool?
        public var dk: Bool?
        public var download: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Download?
        public var dp: Bool?
        public var du: Bool?
        public var keyboard: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Keyboard?
        public var paste: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Paste?
        public var printing: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Printing?
        public var upload: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Upload?
        public var version: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Version?
        public var wmId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            copy: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Copy? = nil,
            dcp: Bool? = nil,
            dd: Bool? = nil,
            dk: Bool? = nil,
            download: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Download? = nil,
            dp: Bool? = nil,
            du: Bool? = nil,
            keyboard: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Keyboard? = nil,
            paste: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Paste? = nil,
            printing: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Printing? = nil,
            upload: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Upload? = nil,
            version: Cloudflare.ZeroTrustGatewayRuleSettings.BisoAdminControls.Version? = nil,
            wmId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.copy = copy
            self.dcp = dcp
            self.dd = dd
            self.dk = dk
            self.download = download
            self.dp = dp
            self.du = du
            self.keyboard = keyboard
            self.paste = paste
            self.printing = printing
            self.upload = upload
            self.version = version
            self.wmId = wmId
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlockPage: Hashable, Sendable, JSON.Coded {
        public var targetUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var includeContext: Bool?

        public init(targetUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>, includeContext: Bool? = nil) {
            self.targetUri = targetUri
            self.includeContext = includeContext
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckSession: Hashable, Sendable, JSON.Coded {
        public var duration: String?
        public var enforce: Bool?

        public init(duration: String? = nil, enforce: Bool? = nil) {
            self.duration = duration
            self.enforce = enforce
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsResolvers: Hashable, Sendable, JSON.Coded {
        public var ipv4: [Cloudflare.ZeroTrustGatewayDnsResolverSettingsV4]?
        public var ipv6: [Cloudflare.ZeroTrustGatewayDnsResolverSettingsV6]?

        public init(ipv4: [Cloudflare.ZeroTrustGatewayDnsResolverSettingsV4]? = nil, ipv6: [Cloudflare.ZeroTrustGatewayDnsResolverSettingsV6]? = nil) {
            self.ipv4 = ipv4
            self.ipv6 = ipv6
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Egress: Hashable, Sendable, JSON.Coded {
        public var ipv4: String?
        public var ipv4Fallback: String?
        public var ipv6: String?

        public init(ipv4: String? = nil, ipv4Fallback: String? = nil, ipv6: String? = nil) {
            self.ipv4 = ipv4
            self.ipv4Fallback = ipv4Fallback
            self.ipv6 = ipv6
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Forward: Hashable, Sendable, JSON.Coded {
        public var workerId: String

        public init(workerId: String) {
            self.workerId = workerId
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct L4override: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var port: Int64?

        public init(ip: String? = nil, port: Int64? = nil) {
            self.ip = ip
            self.port = port
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var includeContext: Bool?
        public var msg: String?
        public var supportUrl: String?

        public init(enabled: Bool? = nil, includeContext: Bool? = nil, msg: String? = nil, supportUrl: String? = nil) {
            self.enabled = enabled
            self.includeContext = includeContext
            self.msg = msg
            self.supportUrl = supportUrl
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quarantine: Hashable, Sendable, JSON.Coded {
        public var fileTypes: [Cloudflare.ZeroTrustGatewayRuleSettings.Quarantine.FileTypes]?

        public init(fileTypes: [Cloudflare.ZeroTrustGatewayRuleSettings.Quarantine.FileTypes]? = nil) {
            self.fileTypes = fileTypes
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public var targetUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var includeContext: Bool?
        public var preservePathAndQuery: Bool?

        public init(targetUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>, includeContext: Bool? = nil, preservePathAndQuery: Bool? = nil) {
            self.targetUri = targetUri
            self.includeContext = includeContext
            self.preservePathAndQuery = preservePathAndQuery
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolveDnsInternally: Hashable, Sendable, JSON.Coded {
        public var fallback: Cloudflare.ZeroTrustGatewayRuleSettings.ResolveDnsInternally.Fallback?
        public var viewId: String?

        public init(fallback: Cloudflare.ZeroTrustGatewayRuleSettings.ResolveDnsInternally.Fallback? = nil, viewId: String? = nil) {
            self.fallback = fallback
            self.viewId = viewId
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRuleSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UntrustedCert: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.ZeroTrustGatewayRuleSettings.UntrustedCert.Action?

        public init(action: Cloudflare.ZeroTrustGatewayRuleSettings.UntrustedCert.Action? = nil) {
            self.action = action
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayGatewayAccount: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayGatewayAccount.Success
        public var result: Cloudflare.ZeroTrustGatewayGatewayAccount.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayGatewayAccount.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayGatewayAccount.Success,
            result: Cloudflare.ZeroTrustGatewayGatewayAccount.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayGatewayAccount.Success {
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

extension Cloudflare.ZeroTrustGatewayGatewayAccount {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.ZeroTrustGatewayGatewayAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var gatewayTag: String?
        public var id: String?
        public var providerName: String?

        public init(gatewayTag: String? = nil, id: String? = nil, providerName: String? = nil) {
            self.gatewayTag = gatewayTag
            self.id = id
            self.providerName = providerName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2ProductCategoriesResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors]?
        public var result: [Cloudflare.AaaAuditLogsV2ProductCategory]?
        public var success: Bool?

        public init(errors: [Cloudflare.Errors]? = nil, result: [Cloudflare.AaaAuditLogsV2ProductCategory]? = nil, success: Bool? = nil) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2HistoryResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors]
        public var result: [Cloudflare.AaaAuditLogsV2]
        public var resultInfo: Cloudflare.AaaAuditLogsV2HistoryResultInfo
        public let success: Cloudflare.AaaAuditLogsV2HistoryResponseCollection.Success

        public init(errors: [Cloudflare.Errors], result: [Cloudflare.AaaAuditLogsV2], resultInfo: Cloudflare.AaaAuditLogsV2HistoryResultInfo) {
            self.errors = errors
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors],
            result: [Cloudflare.AaaAuditLogsV2],
            resultInfo: Cloudflare.AaaAuditLogsV2HistoryResultInfo,
            success: Cloudflare.AaaAuditLogsV2HistoryResponseCollection.Success
        ) {
            self.errors = errors
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.AaaAuditLogsV2HistoryResponseCollection.Success {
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

extension Cloudflare.AaaAuditLogsV2HistoryResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2ResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors]?
        public var resultInfo: Cloudflare.AaaResultInfo?
        public var success: Bool?
        public var result: [Cloudflare.AaaAuditLogsV2]?

        public init(errors: [Cloudflare.Errors]? = nil, resultInfo: Cloudflare.AaaResultInfo? = nil, success: Bool? = nil, result: [Cloudflare.AaaAuditLogsV2]? = nil) {
            self.errors = errors
            self.resultInfo = resultInfo
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAnalyticsStreamUsageResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.UsageAnalyticsApiError]
        public var result: [Cloudflare.UsageAnalyticsStreamUsageDataPoint]
        public var success: Bool
        public var messages: [Cloudflare.UsageAnalyticsApiMessage]?

        public init(errors: [Cloudflare.UsageAnalyticsApiError], result: [Cloudflare.UsageAnalyticsStreamUsageDataPoint], success: Bool, messages: [Cloudflare.UsageAnalyticsApiMessage]? = nil) {
            self.errors = errors
            self.result = result
            self.success = success
            self.messages = messages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityAgentResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursors: Cloudflare.Cursors
        public var from: Int64
        public var perPage: Int64
        public var to: Int64

        public init(count: Int64, cursors: Cloudflare.Cursors, from: Int64, perPage: Int64, to: Int64) {
            self.count = count
            self.cursors = cursors
            self.from = from
            self.perPage = perPage
            self.to = to
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityTelemetryEvent: Hashable, Sendable, JSON.Coded {
        @Named("$metadata")
        public var metadata: Cloudflare.WorkersObservabilityTelemetryEvent.Metadata
        public var dataset: String
        public var source: Cloudflare.WorkersObservabilityTelemetryEvent.Source
        public var timestamp: Int64
        @Named("$containers")
        public var containers: JSON?
        @Named("$workers")
        public var workers: Cloudflare.WorkersObservabilityTelemetryEvent.Workers?
        public var links: [Cloudflare.WorkersObservabilitySpanLink]?

        @inline(never)
        public init(
            metadata: Cloudflare.WorkersObservabilityTelemetryEvent.Metadata,
            dataset: String,
            source: Cloudflare.WorkersObservabilityTelemetryEvent.Source,
            timestamp: Int64,
            containers: JSON? = nil,
            workers: Cloudflare.WorkersObservabilityTelemetryEvent.Workers? = nil,
            links: [Cloudflare.WorkersObservabilitySpanLink]? = nil
        ) {
            self.metadata = metadata
            self.dataset = dataset
            self.source = source
            self.timestamp = timestamp
            self.containers = containers
            self.workers = workers
            self.links = links
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Metadata.SpanStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unset": .unset
            case "ok": .ok
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unset: "unset"
        case .ok: "ok"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Metadata {
    public enum SpanStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unset
        case ok
        case error
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fetch": .fetch
            case "scheduled": .scheduled
            case "alarm": .alarm
            case "cron": .cron
            case "queue": .queue
            case "email": .email
            case "tail": .tail
            case "rpc": .rpc
            case "jsrpc": .jsrpc
            case "websocket": .websocket
            case "workflow": .workflow
            case "connect": .connect
            case "custom": .custom
            case "hibernate": .hibernate
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fetch: "fetch"
        case .scheduled: "scheduled"
        case .alarm: "alarm"
        case .cron: "cron"
        case .queue: "queue"
        case .email: "email"
        case .tail: "tail"
        case .rpc: "rpc"
        case .jsrpc: "jsrpc"
        case .websocket: "websocket"
        case .workflow: "workflow"
        case .connect: "connect"
        case .custom: "custom"
        case .hibernate: "hibernate"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object.ExecutionModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "durableObject": .durableObject
            case "stateless": .stateless
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .durableObject: "durableObject"
        case .stateless: "stateless"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fetch
        case scheduled
        case alarm
        case cron
        case queue
        case email
        case tail
        case rpc
        case jsrpc
        case websocket
        case workflow
        case connect
        case custom
        case hibernate
        case unknown
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object {
    public enum ExecutionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case durableObject
        case stateless
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fetch": .fetch
            case "scheduled": .scheduled
            case "alarm": .alarm
            case "cron": .cron
            case "queue": .queue
            case "email": .email
            case "tail": .tail
            case "rpc": .rpc
            case "jsrpc": .jsrpc
            case "websocket": .websocket
            case "workflow": .workflow
            case "connect": .connect
            case "custom": .custom
            case "hibernate": .hibernate
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fetch: "fetch"
        case .scheduled: "scheduled"
        case .alarm: "alarm"
        case .cron: "cron"
        case .queue: "queue"
        case .email: "email"
        case .tail: "tail"
        case .rpc: "rpc"
        case .jsrpc: "jsrpc"
        case .websocket: "websocket"
        case .workflow: "workflow"
        case .connect: "connect"
        case .custom: "custom"
        case .hibernate: "hibernate"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.ExecutionModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "durableObject": .durableObject
            case "stateless": .stateless
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .durableObject: "durableObject"
        case .stateless: "stateless"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiagnosticsChannelEvents: Hashable, Sendable, JSON.Coded {
        public var channel: String
        public var message: String
        public var timestamp: Double

        public init(channel: String, message: String, timestamp: Double) {
            self.channel = channel
            self.message = message
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fetch
        case scheduled
        case alarm
        case cron
        case queue
        case email
        case tail
        case rpc
        case jsrpc
        case websocket
        case workflow
        case connect
        case custom
        case hibernate
        case unknown
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs {
    public enum ExecutionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case durableObject
        case stateless
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["scriptName", "outcome", "eventType", "wallTimeMs", "cpuTimeMs"]) {
                    return .cpuTimeMs(try Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["scriptName", "eventType"]) { return .object(try Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object.coder.json(value)
                case .cpuTimeMs(let value): try Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object.EventType
        @Named("scriptName")
        public var scriptName: String
        @Named("durableObjectId")
        public var durableObjectId: String?
        public var entrypoint: String?
        public var event: JSON?
        @Named("executionModel")
        public var executionModel: Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object.ExecutionModel?
        public var gateway: Cloudflare.Gateway?
        public var outcome: String?
        public var preview: Cloudflare.Preview?
        @Named("requestId")
        public var requestId: String?
        @Named("scriptVersion")
        public var scriptVersion: Cloudflare.ScriptVersion?
        @Named("spanId")
        public var spanId: String?
        @Named("traceId")
        public var traceId: String?
        public var truncated: Bool?

        public init(
            eventType: Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object.EventType,
            scriptName: String,
            durableObjectId: String? = nil,
            entrypoint: String? = nil,
            event: JSON? = nil,
            executionModel: Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object.ExecutionModel? = nil,
            gateway: Cloudflare.Gateway? = nil,
            outcome: String? = nil,
            preview: Cloudflare.Preview? = nil,
            requestId: String? = nil,
            scriptVersion: Cloudflare.ScriptVersion? = nil,
            spanId: String? = nil,
            traceId: String? = nil,
            truncated: Bool? = nil
        ) {
            self.eventType = eventType
            self.scriptName = scriptName
            self.durableObjectId = durableObjectId
            self.entrypoint = entrypoint
            self.event = event
            self.executionModel = executionModel
            self.gateway = gateway
            self.outcome = outcome
            self.preview = preview
            self.requestId = requestId
            self.scriptVersion = scriptVersion
            self.spanId = spanId
            self.traceId = traceId
            self.truncated = truncated
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Workers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CpuTimeMs: Hashable, Sendable, JSON.Coded {
        @Named("cpuTimeMs")
        public var cpuTimeMs: Double
        @Named("eventType")
        public var eventType: Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.EventType
        public var outcome: String
        @Named("scriptName")
        public var scriptName: String
        @Named("wallTimeMs")
        public var wallTimeMs: Double
        @Named("diagnosticsChannelEvents")
        public var diagnosticsChannelEvents: [Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.DiagnosticsChannelEvents]?
        @Named("dispatchNamespace")
        public var dispatchNamespace: String?
        @Named("durableObjectId")
        public var durableObjectId: String?
        public var entrypoint: String?
        public var event: JSON?
        @Named("executionModel")
        public var executionModel: Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.ExecutionModel?
        public var gateway: Cloudflare.Gateway?
        public var preview: Cloudflare.Preview?
        @Named("requestId")
        public var requestId: String?
        @Named("scriptVersion")
        public var scriptVersion: Cloudflare.ScriptVersion?
        @Named("spanId")
        public var spanId: String?
        @Named("traceId")
        public var traceId: String?
        public var truncated: Bool?

        public init(
            cpuTimeMs: Double,
            eventType: Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.EventType,
            outcome: String,
            scriptName: String,
            wallTimeMs: Double,
            diagnosticsChannelEvents: [Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.DiagnosticsChannelEvents]? = nil,
            dispatchNamespace: String? = nil,
            durableObjectId: String? = nil,
            entrypoint: String? = nil,
            event: JSON? = nil,
            executionModel: Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs.ExecutionModel? = nil,
            gateway: Cloudflare.Gateway? = nil,
            preview: Cloudflare.Preview? = nil,
            requestId: String? = nil,
            scriptVersion: Cloudflare.ScriptVersion? = nil,
            spanId: String? = nil,
            traceId: String? = nil,
            truncated: Bool? = nil
        ) {
            self.cpuTimeMs = cpuTimeMs
            self.eventType = eventType
            self.outcome = outcome
            self.scriptName = scriptName
            self.wallTimeMs = wallTimeMs
            self.diagnosticsChannelEvents = diagnosticsChannelEvents
            self.dispatchNamespace = dispatchNamespace
            self.durableObjectId = durableObjectId
            self.entrypoint = entrypoint
            self.event = event
            self.executionModel = executionModel
            self.gateway = gateway
            self.preview = preview
            self.requestId = requestId
            self.scriptVersion = scriptVersion
            self.spanId = spanId
            self.traceId = traceId
            self.truncated = truncated
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent.Source {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var account: String?
        @Named("cloudService")
        public var cloudService: String?
        @Named("coldStart")
        public var coldStart: Int64?
        public var cost: Int64?
        public var duration: Int64?
        @Named("endTime")
        public var endTime: Int64?
        @Named("endTimeNs")
        public var endTimeNs: String?
        public var error: String?
        @Named("errorTemplate")
        public var errorTemplate: String?
        @Named("eventSize")
        public var eventSize: Int64?
        public var fingerprint: String?
        public var level: String?
        public var message: String?
        @Named("messageTemplate")
        public var messageTemplate: String?
        @Named("metricName")
        public var metricName: String?
        public var origin: String?
        @Named("parentSpanId")
        public var parentSpanId: String?
        public var provider: String?
        @Named("rayId")
        public var rayId: String?
        public var region: String?
        @Named("requestId")
        public var requestId: String?
        public var service: String?
        @Named("spanId")
        public var spanId: String?
        @Named("spanName")
        public var spanName: String?
        @Named("spanStatus")
        public var spanStatus: Cloudflare.WorkersObservabilityTelemetryEvent.Metadata.SpanStatus?
        @Named("spanStatusMessage")
        public var spanStatusMessage: String?
        @Named("stackId")
        public var stackId: String?
        @Named("startTime")
        public var startTime: Int64?
        @Named("startTimeNs")
        public var startTimeNs: String?
        @Named("statusCode")
        public var statusCode: Int64?
        @Named("timestampNs")
        public var timestampNs: String?
        @Named("traceDuration")
        public var traceDuration: Int64?
        @Named("traceId")
        public var traceId: String?
        @Named("transactionName")
        public var transactionName: String?
        public var trigger: String?
        public var type: String?
        public var url: String?

        @inline(never)
        public init(
            id: String,
            account: String? = nil,
            cloudService: String? = nil,
            coldStart: Int64? = nil,
            cost: Int64? = nil,
            duration: Int64? = nil,
            endTime: Int64? = nil,
            endTimeNs: String? = nil,
            error: String? = nil,
            errorTemplate: String? = nil,
            eventSize: Int64? = nil,
            fingerprint: String? = nil,
            level: String? = nil,
            message: String? = nil,
            messageTemplate: String? = nil,
            metricName: String? = nil,
            origin: String? = nil,
            parentSpanId: String? = nil,
            provider: String? = nil,
            rayId: String? = nil,
            region: String? = nil,
            requestId: String? = nil,
            service: String? = nil,
            spanId: String? = nil,
            spanName: String? = nil,
            spanStatus: Cloudflare.WorkersObservabilityTelemetryEvent.Metadata.SpanStatus? = nil,
            spanStatusMessage: String? = nil,
            stackId: String? = nil,
            startTime: Int64? = nil,
            startTimeNs: String? = nil,
            statusCode: Int64? = nil,
            timestampNs: String? = nil,
            traceDuration: Int64? = nil,
            traceId: String? = nil,
            transactionName: String? = nil,
            trigger: String? = nil,
            type: String? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.account = account
            self.cloudService = cloudService
            self.coldStart = coldStart
            self.cost = cost
            self.duration = duration
            self.endTime = endTime
            self.endTimeNs = endTimeNs
            self.error = error
            self.errorTemplate = errorTemplate
            self.eventSize = eventSize
            self.fingerprint = fingerprint
            self.level = level
            self.message = message
            self.messageTemplate = messageTemplate
            self.metricName = metricName
            self.origin = origin
            self.parentSpanId = parentSpanId
            self.provider = provider
            self.rayId = rayId
            self.region = region
            self.requestId = requestId
            self.service = service
            self.spanId = spanId
            self.spanName = spanName
            self.spanStatus = spanStatus
            self.spanStatusMessage = spanStatusMessage
            self.stackId = stackId
            self.startTime = startTime
            self.startTimeNs = startTimeNs
            self.statusCode = statusCode
            self.timestampNs = timestampNs
            self.traceDuration = traceDuration
            self.traceId = traceId
            self.transactionName = transactionName
            self.trigger = trigger
            self.type = type
            self.url = url
        }
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent {
    public enum Workers: Hashable, Sendable, JSON.Coded {
        indirect case object(Cloudflare.WorkersObservabilityTelemetryEvent.Workers.Object)
        indirect case cpuTimeMs(Cloudflare.WorkersObservabilityTelemetryEvent.Workers.CpuTimeMs)
        case other(JSON)
    }
}

extension Cloudflare.WorkersObservabilityTelemetryEvent {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}
