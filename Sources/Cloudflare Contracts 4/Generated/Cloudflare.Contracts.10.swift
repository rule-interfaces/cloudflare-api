public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skills: Skills.Interface, Sendable {
        public protocol Interface {
            var output: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output { get }
            func get(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get
            func run(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                skillId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Request.Run
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "skills"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "skills"
        \.skillId
        "run"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Request.Run.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Messages2]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Success

        public init(errors: [Cloudflare.Messages2], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills.OutputStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "no_output": .noOutput
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .noOutput: "no_output"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills.OutputValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid_json": .invalidJson
            case "schema_invalid": .schemaInvalid
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalidJson: "invalid_json"
        case .schemaInvalid: "schema_invalid"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills {
    public enum OutputStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case noOutput
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills {
    public enum OutputValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalidJson
        case schemaInvalid
        case unknown
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Skills: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var outputStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills.OutputStatus
        public var skillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var outputSavedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var outputValidationStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills.OutputValidationStatus?

        public init(
            name: String,
            outputStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills.OutputStatus,
            skillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            outputSavedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            outputValidationStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills.OutputValidationStatus? = nil
        ) {
            self.name = name
            self.outputStatus = outputStatus
            self.skillId = skillId
            self.outputSavedAt = outputSavedAt
            self.outputValidationStatus = outputValidationStatus
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var skills: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills]

        public init(count: Int64, skills: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get.Result.Skills]) {
            self.count = count
            self.skills = skills
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill.Persisted {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill.SkillId {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill {
    public enum Persisted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill {
    public enum SkillId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultSummarySkill = "default-summary-skill"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill.Persisted {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill.SkillId {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill {
    public enum Persisted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill {
    public enum SkillId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultTaggingSkill = "default-tagging-skill"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment.Granularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact_indicator": .exactIndicator
            case "subdomain": .subdomain
            case "path": .path
            case "full_domain": .fullDomain
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exactIndicator: "exact_indicator"
        case .subdomain: "subdomain"
        case .path: "path"
        case .fullDomain: "full_domain"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment.Ownership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actor_owned": .actorOwned
            case "compromised": .compromised
            case "abused_service": .abusedService
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actorOwned: "actor_owned"
        case .compromised: "compromised"
        case .abusedService: "abused_service"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment {
    public enum Granularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exactIndicator
        case subdomain
        case path
        case fullDomain
        case unknown
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actorOwned
        case compromised
        case abusedService
        case unknown
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification.AlternativeRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "c2": .c2
            case "dropper": .dropper
            case "phishing_host": .phishingHost
            case "loader": .loader
            case "exfil": .exfil
            case "recon": .recon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .c2: "c2"
        case .dropper: "dropper"
        case .phishingHost: "phishing_host"
        case .loader: "loader"
        case .exfil: "exfil"
        case .recon: "recon"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification.Confidence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "medium": .medium
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification.PrimaryRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "c2": .c2
            case "dropper": .dropper
            case "phishing_host": .phishingHost
            case "loader": .loader
            case "exfil": .exfil
            case "recon": .recon
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .c2: "c2"
        case .dropper: "dropper"
        case .phishingHost: "phishing_host"
        case .loader: "loader"
        case .exfil: "exfil"
        case .recon: "recon"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification {
    public enum AlternativeRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case c2
        case dropper
        case phishingHost
        case loader
        case exfil
        case recon
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification {
    public enum Confidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case medium
        case low
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification {
    public enum PrimaryRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case c2
        case dropper
        case phishingHost
        case loader
        case exfil
        case recon
        case unknown
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.ProcessingMethod {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.SkillName {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.SkillVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata {
    public enum ProcessingMethod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llmRefined = "llm_refined"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata {
    public enum SkillName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iocContextSkill = "ioc-context-skill"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata {
    public enum SkillVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _110 = "1.1.0"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var contextSnippet: String
        public var fetchedAt: String
        public var publishedAt: String
        public var sourceArticleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sourceFeedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sourceFeedName: String
        public var sourceUrl: String
        public var sourceFeedCategory: String?

        public init(
            contextSnippet: String,
            fetchedAt: String,
            publishedAt: String,
            sourceArticleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sourceFeedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sourceFeedName: String,
            sourceUrl: String,
            sourceFeedCategory: String? = nil
        ) {
            self.contextSnippet = contextSnippet
            self.fetchedAt = fetchedAt
            self.publishedAt = publishedAt
            self.sourceArticleId = sourceArticleId
            self.sourceFeedId = sourceFeedId
            self.sourceFeedName = sourceFeedName
            self.sourceUrl = sourceUrl
            self.sourceFeedCategory = sourceFeedCategory
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfrastructureAssessment: Hashable, Sendable, JSON.Coded {
        public var affectedScope: String
        public var explanation: String
        public var granularity:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment.Granularity
        public var ownership:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment.Ownership
        public var parentDomainLegitimate: Bool?

        public init(
            affectedScope: String,
            explanation: String,
            granularity:
                CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment
                .Granularity,
            ownership:
                CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment.Ownership,
            parentDomainLegitimate: Bool? = nil
        ) {
            self.affectedScope = affectedScope
            self.explanation = explanation
            self.granularity = granularity
            self.ownership = ownership
            self.parentDomainLegitimate = parentDomainLegitimate
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleClassification: Hashable, Sendable, JSON.Coded {
        public var confidence:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification.Confidence
        public var evidenceSnippet: String
        public var primaryRole:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification.PrimaryRole
        public var alternativeRoles:
            [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification.AlternativeRoles]?

        public init(
            confidence:
                CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification.Confidence,
            evidenceSnippet: String,
            primaryRole:
                CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification.PrimaryRole,
            alternativeRoles:
                [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification
                .AlternativeRoles]? = nil
        ) {
            self.confidence = confidence
            self.evidenceSnippet = evidenceSnippet
            self.primaryRole = primaryRole
            self.alternativeRoles = alternativeRoles
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillMetadata: Hashable, Sendable, JSON.Coded {
        public let processingMethod:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.ProcessingMethod
        public let skillName:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.SkillName
        public let skillVersion:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.SkillVersion

        public init() {
            self.processingMethod = .llmRefined
            self.skillName = .iocContextSkill
            self.skillVersion = ._110
        }

        private init(
            processingMethod:
                CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.ProcessingMethod,
            skillName: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.SkillName,
            skillVersion: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata.SkillVersion
        ) {
            self.processingMethod = processingMethod
            self.skillName = skillName
            self.skillVersion = skillVersion
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.SchemaVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enrichments: Hashable, Sendable, JSON.Coded {
        public var context: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.Context
        public var infrastructureAssessment:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment
        public var roleClassification:
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification
        public var skillMetadata: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata
        public var targetIndicatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var targetIndicatorType: String
        public var targetIndicatorValue: String

        public init(
            context: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.Context,
            infrastructureAssessment:
                CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.InfrastructureAssessment,
            roleClassification: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.RoleClassification,
            skillMetadata: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments.SkillMetadata,
            targetIndicatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            targetIndicatorType: String,
            targetIndicatorValue: String
        ) {
            self.context = context
            self.infrastructureAssessment = infrastructureAssessment
            self.roleClassification = roleClassification
            self.skillMetadata = skillMetadata
            self.targetIndicatorId = targetIndicatorId
            self.targetIndicatorType = targetIndicatorType
            self.targetIndicatorValue = targetIndicatorValue
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput {
    public enum SchemaVersion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _110 = "1.1.0"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.Persisted {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.SkillId {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomOutput: Hashable, Sendable, JSON.Coded {
        public var enrichments: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments]
        public var generatedAt: String
        public let schemaVersion: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.SchemaVersion
        public var sourceArticleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(
            enrichments: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments],
            generatedAt: String,
            sourceArticleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.enrichments = enrichments
            self.generatedAt = generatedAt
            self.sourceArticleId = sourceArticleId
            self.schemaVersion = ._110
        }

        private init(
            enrichments: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.Enrichments],
            generatedAt: String,
            schemaVersion: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput.SchemaVersion,
            sourceArticleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.enrichments = enrichments
            self.generatedAt = generatedAt
            self.schemaVersion = schemaVersion
            self.sourceArticleId = sourceArticleId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill {
    public enum Persisted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill {
    public enum SkillId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultIocContextSkill = "default-ioc-context-skill"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any` {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["persisted"] == .bool(true) && json["skill_id"] == .string("default-ioc-context-skill") {
                    return .defaultIocContextSkill(
                        try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.coder.parse(json: json)
                    )
                }
                if json.isObject && json["persisted"] == .bool(true) && json["skill_id"] == .string("default-summary-skill") {
                    return .defaultSummarySkill(try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill.coder.parse(json: json))
                }
                if json.isObject && json["persisted"] == .bool(true) && json["skill_id"] == .string("default-tagging-skill") {
                    return .defaultTaggingSkill(try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultSummarySkill(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill.coder.json(value)
                case .defaultTaggingSkill(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill.coder.json(value)

                case .defaultIocContextSkill(let value):
                    try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any` {
    @Coded(keys: .snake)
    public struct DefaultSummarySkill: Hashable, Sendable, JSON.Coded {
        public let persisted: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill.Persisted
        public let skillId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill.SkillId
        public var skillVersion: String
        public var summary: String
        public var bulletPoints: Cloudflare.BulletPoints?

        public init(skillVersion: String, summary: String, bulletPoints: Cloudflare.BulletPoints? = nil) {
            self.skillVersion = skillVersion
            self.summary = summary
            self.bulletPoints = bulletPoints
            self.persisted = .`true`
            self.skillId = .defaultSummarySkill
        }

        private init(
            persisted: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill.Persisted,
            skillId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill.SkillId,
            skillVersion: String,
            summary: String,
            bulletPoints: Cloudflare.BulletPoints?
        ) {
            self.persisted = persisted
            self.skillId = skillId
            self.skillVersion = skillVersion
            self.summary = summary
            self.bulletPoints = bulletPoints
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultTaggingSkill: Hashable, Sendable, JSON.Coded {
        public let persisted: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill.Persisted
        public let skillId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill.SkillId
        public var tagSkillVersion: String
        public var tags: [Cloudflare.Tags4]

        public init(tagSkillVersion: String, tags: [Cloudflare.Tags4]) {
            self.tagSkillVersion = tagSkillVersion
            self.tags = tags
            self.persisted = .`true`
            self.skillId = .defaultTaggingSkill
        }

        private init(
            persisted: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill.Persisted,
            skillId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill.SkillId,
            tagSkillVersion: String,
            tags: [Cloudflare.Tags4]
        ) {
            self.persisted = persisted
            self.skillId = skillId
            self.tagSkillVersion = tagSkillVersion
            self.tags = tags
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultIocContextSkill: Hashable, Sendable, JSON.Coded {
        public var articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var customOutput: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput
        public var customSkillVersion: String
        public var outputSchema: String
        public let persisted: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.Persisted
        public let skillId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.SkillId

        public init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            customOutput: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput,
            customSkillVersion: String,
            outputSchema: String
        ) {
            self.articleId = articleId
            self.customOutput = customOutput
            self.customSkillVersion = customSkillVersion
            self.outputSchema = outputSchema
            self.persisted = .`true`
            self.skillId = .defaultIocContextSkill
        }

        private init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            customOutput: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.CustomOutput,
            customSkillVersion: String,
            outputSchema: String,
            persisted: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.Persisted,
            skillId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill.SkillId
        ) {
            self.articleId = articleId
            self.customOutput = customOutput
            self.customSkillVersion = customSkillVersion
            self.outputSchema = outputSchema
            self.persisted = persisted
            self.skillId = skillId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray {
                    return .list(try JSON.Array(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput.List.coder).parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case text2(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutputParseStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "parsed": .parsed
            case "invalid_json": .invalidJson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .parsed: "parsed"
        case .invalidJson: "invalid_json"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutputValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid_json": .invalidJson
            case "schema_invalid": .schemaInvalid
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalidJson: "invalid_json"
        case .schemaInvalid: "schema_invalid"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.Persisted {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object {
    public enum CustomOutput: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case text2(String)
        indirect case object(JSON)
        indirect case list([CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput.List])
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object {
    public enum CustomOutputParseStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case parsed
        case invalidJson
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object {
    public enum CustomOutputValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalidJson
        case schemaInvalid
        case unknown
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object {
    public enum Persisted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["persisted"] == .bool(true) {
                    return .object(try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.coder.parse(json: json))
                }
                if json.isObject { return .any(try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.coder.json(value)
                case .object(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case defaultSummarySkill(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultSummarySkill)
        indirect case defaultTaggingSkill(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultTaggingSkill)
        indirect case defaultIocContextSkill(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`.DefaultIocContextSkill)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var customOutput: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput
        public var customOutputParseStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutputParseStatus
        public var customOutputValidationStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutputValidationStatus
        public var customSkillVersion: String
        public var outputSchema: String
        public let persisted: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.Persisted
        public var skillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            customOutput: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput,
            customOutputParseStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutputParseStatus,
            customOutputValidationStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutputValidationStatus,
            customSkillVersion: String,
            outputSchema: String,
            skillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.articleId = articleId
            self.customOutput = customOutput
            self.customOutputParseStatus = customOutputParseStatus
            self.customOutputValidationStatus = customOutputValidationStatus
            self.customSkillVersion = customSkillVersion
            self.outputSchema = outputSchema
            self.skillId = skillId
            self.persisted = .`true`
        }

        private init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            customOutput: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutput,
            customOutputParseStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutputParseStatus,
            customOutputValidationStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.CustomOutputValidationStatus,
            customSkillVersion: String,
            outputSchema: String,
            persisted: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object.Persisted,
            skillId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.articleId = articleId
            self.customOutput = customOutput
            self.customOutputParseStatus = customOutputParseStatus
            self.customOutputValidationStatus = customOutputValidationStatus
            self.customSkillVersion = customSkillVersion
            self.outputSchema = outputSchema
            self.persisted = persisted
            self.skillId = skillId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case any(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.`Any`)
        indirect case object(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run.Result.Object)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Reply.Run {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
