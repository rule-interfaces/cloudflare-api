public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionMemberResponseWithPolicies: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionMemberResponseWithPolicies.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamMemberWithPolicies]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamMemberWithPolicies]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionMemberResponseWithPolicies.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamMemberWithPolicies]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionMemberResponseWithPolicies.Success {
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

extension Cloudflare.IamCollectionMemberResponseWithPolicies {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleMemberResponseWithPolicies: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleMemberResponseWithPolicies.Success
        public var result: Cloudflare.IamMemberWithPolicies?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamMemberWithPolicies? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleMemberResponseWithPolicies.Success, result: Cloudflare.IamMemberWithPolicies?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleMemberResponseWithPolicies.Success {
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

extension Cloudflare.IamSingleMemberResponseWithPolicies {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerScan: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let scanType: Cloudflare.VulnScannerScan.ScanType
        public var status: Cloudflare.VulnScannerScan.Status
        public var targetEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var report: Cloudflare.VulnScannerScan.Report?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Cloudflare.VulnScannerScan.Status,
            targetEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            report: Cloudflare.VulnScannerScan.Report? = nil
        ) {
            self.id = id
            self.status = status
            self.targetEnvironmentId = targetEnvironmentId
            self.report = report
            self.scanType = .bola
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            scanType: Cloudflare.VulnScannerScan.ScanType,
            status: Cloudflare.VulnScannerScan.Status,
            targetEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            report: Cloudflare.VulnScannerScan.Report?
        ) {
            self.id = id
            self.scanType = scanType
            self.status = status
            self.targetEnvironmentId = targetEnvironmentId
            self.report = report
        }
    }
}

extension Cloudflare.VulnScannerScan.Report.ReportSchemaVersion {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerScan.Report {
    public enum ReportSchemaVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}

extension Cloudflare.VulnScannerScan.ScanType {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerScan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "scheduled": .scheduled
            case "planning": .planning
            case "running": .running
            case "finished": .finished
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .scheduled: "scheduled"
        case .planning: "planning"
        case .running: "running"
        case .finished: "finished"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VulnScannerScan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Report: Hashable, Sendable, JSON.Coded {
        public var report: Cloudflare.VulnScannerBolaReportV1
        public let reportSchemaVersion: Cloudflare.VulnScannerScan.Report.ReportSchemaVersion

        public init(report: Cloudflare.VulnScannerBolaReportV1) {
            self.report = report
            self.reportSchemaVersion = .v1
        }

        private init(report: Cloudflare.VulnScannerBolaReportV1, reportSchemaVersion: Cloudflare.VulnScannerScan.Report.ReportSchemaVersion) {
            self.report = report
            self.reportSchemaVersion = reportSchemaVersion
        }
    }
}

extension Cloudflare.VulnScannerScan {
    public enum ScanType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bola
    }
}

extension Cloudflare.VulnScannerScan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case scheduled
        case planning
        case running
        case finished
        case failed
        case other(String)
    }
}
