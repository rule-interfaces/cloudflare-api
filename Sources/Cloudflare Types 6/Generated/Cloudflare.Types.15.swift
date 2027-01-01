public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotManagementBotFightModeConfig: Hashable, Sendable, JSON.Coded {
        public var aiAgents: Cloudflare.BotManagementAiAgents?
        public var aiBotsMigrationOptOut: Bool?
        public var aiBotsProtection: Cloudflare.BotManagementBotFightModeConfig.AiBotsProtection?
        public var aiSearch: Cloudflare.BotManagementBotFightModeConfig.AiSearch?
        public var aiTraining: Cloudflare.BotManagementBotFightModeConfig.AiTraining?
        public var aiUser: Cloudflare.BotManagementBotFightModeConfig.AiUser?
        public var botPreferenceSyncEnabled: Bool?
        public var cfRobotsVariant: Cloudflare.BotManagementBotFightModeConfig.CfRobotsVariant?
        public var contentBotsProtection: Cloudflare.BotManagementBotFightModeConfig.ContentBotsProtection?
        public var crawlerProtection: Cloudflare.BotManagementBotFightModeConfig.CrawlerProtection?
        public var enableJs: Bool?
        public var isRobotsTxtManaged: Bool?
        public var jsdApiResultsEnabled: Bool?
        public var usingLatestModel: Bool?
        public var fightMode: Bool?
        public var staleZoneConfiguration: Cloudflare.BotManagementBotFightModeConfig.StaleZoneConfiguration?

        public init(
            aiAgents: Cloudflare.BotManagementAiAgents? = nil,
            aiBotsMigrationOptOut: Bool? = nil,
            aiBotsProtection: Cloudflare.BotManagementBotFightModeConfig.AiBotsProtection? = nil,
            aiSearch: Cloudflare.BotManagementBotFightModeConfig.AiSearch? = nil,
            aiTraining: Cloudflare.BotManagementBotFightModeConfig.AiTraining? = nil,
            aiUser: Cloudflare.BotManagementBotFightModeConfig.AiUser? = nil,
            botPreferenceSyncEnabled: Bool? = nil,
            cfRobotsVariant: Cloudflare.BotManagementBotFightModeConfig.CfRobotsVariant? = nil,
            contentBotsProtection: Cloudflare.BotManagementBotFightModeConfig.ContentBotsProtection? = nil,
            crawlerProtection: Cloudflare.BotManagementBotFightModeConfig.CrawlerProtection? = nil,
            enableJs: Bool? = nil,
            isRobotsTxtManaged: Bool? = nil,
            jsdApiResultsEnabled: Bool? = nil,
            usingLatestModel: Bool? = nil,
            fightMode: Bool? = nil,
            staleZoneConfiguration: Cloudflare.BotManagementBotFightModeConfig.StaleZoneConfiguration? = nil
        ) {
            self.aiAgents = aiAgents
            self.aiBotsMigrationOptOut = aiBotsMigrationOptOut
            self.aiBotsProtection = aiBotsProtection
            self.aiSearch = aiSearch
            self.aiTraining = aiTraining
            self.aiUser = aiUser
            self.botPreferenceSyncEnabled = botPreferenceSyncEnabled
            self.cfRobotsVariant = cfRobotsVariant
            self.contentBotsProtection = contentBotsProtection
            self.crawlerProtection = crawlerProtection
            self.enableJs = enableJs
            self.isRobotsTxtManaged = isRobotsTxtManaged
            self.jsdApiResultsEnabled = jsdApiResultsEnabled
            self.usingLatestModel = usingLatestModel
            self.fightMode = fightMode
            self.staleZoneConfiguration = staleZoneConfiguration
        }
    }
}

extension Cloudflare.BotManagementBotFightModeConfig.AiBotsProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "disabled": .disabled
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .disabled: "disabled"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBotFightModeConfig.AiSearch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBotFightModeConfig.AiTraining {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "disallow": .disallow
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .disallow: "disallow"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBotFightModeConfig.AiUser {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBotFightModeConfig.CfRobotsVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "policy_only": .policyOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .policyOnly: "policy_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBotFightModeConfig.ContentBotsProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementBotFightModeConfig.CrawlerProtection {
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

extension Cloudflare.BotManagementBotFightModeConfig {
    public enum AiBotsProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case disabled
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementBotFightModeConfig {
    public enum AiSearch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementBotFightModeConfig {
    public enum AiTraining: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case disallow
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementBotFightModeConfig {
    public enum AiUser: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementBotFightModeConfig {
    public enum CfRobotsVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case policyOnly
        case other(String)
    }
}

extension Cloudflare.BotManagementBotFightModeConfig {
    public enum ContentBotsProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case disabled
        case other(String)
    }
}

extension Cloudflare.BotManagementBotFightModeConfig {
    public enum CrawlerProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.BotManagementBotFightModeConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaleZoneConfiguration: Hashable, Sendable, JSON.Coded {
        public var optimizeWordpress: Bool?
        public var sbfmDefinitelyAutomated: String?
        public var sbfmLikelyAutomated: String?
        public var sbfmStaticResourceProtection: String?
        public var sbfmVerifiedBots: String?
        public var suppressSessionScore: Bool?

        public init(
            optimizeWordpress: Bool? = nil,
            sbfmDefinitelyAutomated: String? = nil,
            sbfmLikelyAutomated: String? = nil,
            sbfmStaticResourceProtection: String? = nil,
            sbfmVerifiedBots: String? = nil,
            suppressSessionScore: Bool? = nil
        ) {
            self.optimizeWordpress = optimizeWordpress
            self.sbfmDefinitelyAutomated = sbfmDefinitelyAutomated
            self.sbfmLikelyAutomated = sbfmLikelyAutomated
            self.sbfmStaticResourceProtection = sbfmStaticResourceProtection
            self.sbfmVerifiedBots = sbfmVerifiedBots
            self.suppressSessionScore = suppressSessionScore
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotManagementSbfmDefinitelyConfig: Hashable, Sendable, JSON.Coded {
        public var aiAgents: Cloudflare.BotManagementAiAgents?
        public var aiBotsMigrationOptOut: Bool?
        public var aiBotsProtection: Cloudflare.BotManagementSbfmDefinitelyConfig.AiBotsProtection?
        public var aiSearch: Cloudflare.BotManagementSbfmDefinitelyConfig.AiSearch?
        public var aiTraining: Cloudflare.BotManagementSbfmDefinitelyConfig.AiTraining?
        public var aiUser: Cloudflare.BotManagementSbfmDefinitelyConfig.AiUser?
        public var botPreferenceSyncEnabled: Bool?
        public var cfRobotsVariant: Cloudflare.BotManagementSbfmDefinitelyConfig.CfRobotsVariant?
        public var contentBotsProtection: Cloudflare.BotManagementSbfmDefinitelyConfig.ContentBotsProtection?
        public var crawlerProtection: Cloudflare.BotManagementSbfmDefinitelyConfig.CrawlerProtection?
        public var enableJs: Bool?
        public var isRobotsTxtManaged: Bool?
        public var jsdApiResultsEnabled: Bool?
        public var usingLatestModel: Bool?
        public var optimizeWordpress: Bool?
        public var sbfmDefinitelyAutomated: Cloudflare.BotManagementSbfmDefinitelyConfig.SbfmDefinitelyAutomated?
        public var sbfmStaticResourceProtection: Bool?
        public var sbfmVerifiedBots: Cloudflare.BotManagementSbfmDefinitelyConfig.SbfmVerifiedBots?
        public var staleZoneConfiguration: Cloudflare.BotManagementSbfmDefinitelyConfig.StaleZoneConfiguration?

        public init(
            aiAgents: Cloudflare.BotManagementAiAgents? = nil,
            aiBotsMigrationOptOut: Bool? = nil,
            aiBotsProtection: Cloudflare.BotManagementSbfmDefinitelyConfig.AiBotsProtection? = nil,
            aiSearch: Cloudflare.BotManagementSbfmDefinitelyConfig.AiSearch? = nil,
            aiTraining: Cloudflare.BotManagementSbfmDefinitelyConfig.AiTraining? = nil,
            aiUser: Cloudflare.BotManagementSbfmDefinitelyConfig.AiUser? = nil,
            botPreferenceSyncEnabled: Bool? = nil,
            cfRobotsVariant: Cloudflare.BotManagementSbfmDefinitelyConfig.CfRobotsVariant? = nil,
            contentBotsProtection: Cloudflare.BotManagementSbfmDefinitelyConfig.ContentBotsProtection? = nil,
            crawlerProtection: Cloudflare.BotManagementSbfmDefinitelyConfig.CrawlerProtection? = nil,
            enableJs: Bool? = nil,
            isRobotsTxtManaged: Bool? = nil,
            jsdApiResultsEnabled: Bool? = nil,
            usingLatestModel: Bool? = nil,
            optimizeWordpress: Bool? = nil,
            sbfmDefinitelyAutomated: Cloudflare.BotManagementSbfmDefinitelyConfig.SbfmDefinitelyAutomated? = nil,
            sbfmStaticResourceProtection: Bool? = nil,
            sbfmVerifiedBots: Cloudflare.BotManagementSbfmDefinitelyConfig.SbfmVerifiedBots? = nil,
            staleZoneConfiguration: Cloudflare.BotManagementSbfmDefinitelyConfig.StaleZoneConfiguration? = nil
        ) {
            self.aiAgents = aiAgents
            self.aiBotsMigrationOptOut = aiBotsMigrationOptOut
            self.aiBotsProtection = aiBotsProtection
            self.aiSearch = aiSearch
            self.aiTraining = aiTraining
            self.aiUser = aiUser
            self.botPreferenceSyncEnabled = botPreferenceSyncEnabled
            self.cfRobotsVariant = cfRobotsVariant
            self.contentBotsProtection = contentBotsProtection
            self.crawlerProtection = crawlerProtection
            self.enableJs = enableJs
            self.isRobotsTxtManaged = isRobotsTxtManaged
            self.jsdApiResultsEnabled = jsdApiResultsEnabled
            self.usingLatestModel = usingLatestModel
            self.optimizeWordpress = optimizeWordpress
            self.sbfmDefinitelyAutomated = sbfmDefinitelyAutomated
            self.sbfmStaticResourceProtection = sbfmStaticResourceProtection
            self.sbfmVerifiedBots = sbfmVerifiedBots
            self.staleZoneConfiguration = staleZoneConfiguration
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig.AiBotsProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "disabled": .disabled
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .disabled: "disabled"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig.AiSearch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig.AiTraining {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "disallow": .disallow
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .disallow: "disallow"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig.AiUser {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig.CfRobotsVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "policy_only": .policyOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .policyOnly: "policy_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig.ContentBotsProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig.CrawlerProtection {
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

extension Cloudflare.BotManagementSbfmDefinitelyConfig.SbfmDefinitelyAutomated {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig.SbfmVerifiedBots {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum AiBotsProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case disabled
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum AiSearch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum AiTraining: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case disallow
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum AiUser: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum CfRobotsVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case policyOnly
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum ContentBotsProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case disabled
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum CrawlerProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum SbfmDefinitelyAutomated: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case managedChallenge
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    public enum SbfmVerifiedBots: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmDefinitelyConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaleZoneConfiguration: Hashable, Sendable, JSON.Coded {
        public var fightMode: Bool?
        public var sbfmLikelyAutomated: String?

        public init(fightMode: Bool? = nil, sbfmLikelyAutomated: String? = nil) {
            self.fightMode = fightMode
            self.sbfmLikelyAutomated = sbfmLikelyAutomated
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotManagementSbfmLikelyConfig: Hashable, Sendable, JSON.Coded {
        public var aiAgents: Cloudflare.BotManagementAiAgents?
        public var aiBotsMigrationOptOut: Bool?
        public var aiBotsProtection: Cloudflare.BotManagementSbfmLikelyConfig.AiBotsProtection?
        public var aiSearch: Cloudflare.BotManagementSbfmLikelyConfig.AiSearch?
        public var aiTraining: Cloudflare.BotManagementSbfmLikelyConfig.AiTraining?
        public var aiUser: Cloudflare.BotManagementSbfmLikelyConfig.AiUser?
        public var botPreferenceSyncEnabled: Bool?
        public var cfRobotsVariant: Cloudflare.BotManagementSbfmLikelyConfig.CfRobotsVariant?
        public var contentBotsProtection: Cloudflare.BotManagementSbfmLikelyConfig.ContentBotsProtection?
        public var crawlerProtection: Cloudflare.BotManagementSbfmLikelyConfig.CrawlerProtection?
        public var enableJs: Bool?
        public var isRobotsTxtManaged: Bool?
        public var jsdApiResultsEnabled: Bool?
        public var usingLatestModel: Bool?
        public var optimizeWordpress: Bool?
        public var sbfmDefinitelyAutomated: Cloudflare.BotManagementSbfmLikelyConfig.SbfmDefinitelyAutomated?
        public var sbfmLikelyAutomated: Cloudflare.BotManagementSbfmLikelyConfig.SbfmLikelyAutomated?
        public var sbfmStaticResourceProtection: Bool?
        public var sbfmVerifiedBots: Cloudflare.BotManagementSbfmLikelyConfig.SbfmVerifiedBots?
        public var staleZoneConfiguration: Cloudflare.BotManagementSbfmLikelyConfig.StaleZoneConfiguration?

        public init(
            aiAgents: Cloudflare.BotManagementAiAgents? = nil,
            aiBotsMigrationOptOut: Bool? = nil,
            aiBotsProtection: Cloudflare.BotManagementSbfmLikelyConfig.AiBotsProtection? = nil,
            aiSearch: Cloudflare.BotManagementSbfmLikelyConfig.AiSearch? = nil,
            aiTraining: Cloudflare.BotManagementSbfmLikelyConfig.AiTraining? = nil,
            aiUser: Cloudflare.BotManagementSbfmLikelyConfig.AiUser? = nil,
            botPreferenceSyncEnabled: Bool? = nil,
            cfRobotsVariant: Cloudflare.BotManagementSbfmLikelyConfig.CfRobotsVariant? = nil,
            contentBotsProtection: Cloudflare.BotManagementSbfmLikelyConfig.ContentBotsProtection? = nil,
            crawlerProtection: Cloudflare.BotManagementSbfmLikelyConfig.CrawlerProtection? = nil,
            enableJs: Bool? = nil,
            isRobotsTxtManaged: Bool? = nil,
            jsdApiResultsEnabled: Bool? = nil,
            usingLatestModel: Bool? = nil,
            optimizeWordpress: Bool? = nil,
            sbfmDefinitelyAutomated: Cloudflare.BotManagementSbfmLikelyConfig.SbfmDefinitelyAutomated? = nil,
            sbfmLikelyAutomated: Cloudflare.BotManagementSbfmLikelyConfig.SbfmLikelyAutomated? = nil,
            sbfmStaticResourceProtection: Bool? = nil,
            sbfmVerifiedBots: Cloudflare.BotManagementSbfmLikelyConfig.SbfmVerifiedBots? = nil,
            staleZoneConfiguration: Cloudflare.BotManagementSbfmLikelyConfig.StaleZoneConfiguration? = nil
        ) {
            self.aiAgents = aiAgents
            self.aiBotsMigrationOptOut = aiBotsMigrationOptOut
            self.aiBotsProtection = aiBotsProtection
            self.aiSearch = aiSearch
            self.aiTraining = aiTraining
            self.aiUser = aiUser
            self.botPreferenceSyncEnabled = botPreferenceSyncEnabled
            self.cfRobotsVariant = cfRobotsVariant
            self.contentBotsProtection = contentBotsProtection
            self.crawlerProtection = crawlerProtection
            self.enableJs = enableJs
            self.isRobotsTxtManaged = isRobotsTxtManaged
            self.jsdApiResultsEnabled = jsdApiResultsEnabled
            self.usingLatestModel = usingLatestModel
            self.optimizeWordpress = optimizeWordpress
            self.sbfmDefinitelyAutomated = sbfmDefinitelyAutomated
            self.sbfmLikelyAutomated = sbfmLikelyAutomated
            self.sbfmStaticResourceProtection = sbfmStaticResourceProtection
            self.sbfmVerifiedBots = sbfmVerifiedBots
            self.staleZoneConfiguration = staleZoneConfiguration
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.AiBotsProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "disabled": .disabled
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .disabled: "disabled"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.AiSearch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.AiTraining {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "disallow": .disallow
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .disallow: "disallow"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.AiUser {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.CfRobotsVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "policy_only": .policyOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .policyOnly: "policy_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.ContentBotsProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.CrawlerProtection {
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

extension Cloudflare.BotManagementSbfmLikelyConfig.SbfmDefinitelyAutomated {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.SbfmLikelyAutomated {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig.SbfmVerifiedBots {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum AiBotsProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case disabled
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum AiSearch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum AiTraining: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case disallow
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum AiUser: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum CfRobotsVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case policyOnly
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum ContentBotsProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case disabled
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum CrawlerProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum SbfmDefinitelyAutomated: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case managedChallenge
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum SbfmLikelyAutomated: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case managedChallenge
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    public enum SbfmVerifiedBots: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Cloudflare.BotManagementSbfmLikelyConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaleZoneConfiguration: Hashable, Sendable, JSON.Coded {
        public var fightMode: Bool?

        public init(fightMode: Bool? = nil) {
            self.fightMode = fightMode
        }
    }
}
