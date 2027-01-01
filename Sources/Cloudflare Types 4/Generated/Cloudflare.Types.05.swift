public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitStorageConfig: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var type: Cloudflare.RealtimekitStorageConfig.TypeValue
        public var accessKey: String?
        public var accountId: String?
        public var authMethod: Cloudflare.RealtimekitStorageConfig.AuthMethod?
        public var host: String?
        public var password: String?
        public var path: String?
        public var port: Int64?
        public var privateKey: String?
        public var region: String?
        public var secret: String?
        public var username: String?

        public init(
            bucket: String,
            type: Cloudflare.RealtimekitStorageConfig.TypeValue,
            accessKey: String? = nil,
            accountId: String? = nil,
            authMethod: Cloudflare.RealtimekitStorageConfig.AuthMethod? = nil,
            host: String? = nil,
            password: String? = nil,
            path: String? = nil,
            port: Int64? = nil,
            privateKey: String? = nil,
            region: String? = nil,
            secret: String? = nil,
            username: String? = nil
        ) {
            self.bucket = bucket
            self.type = type
            self.accessKey = accessKey
            self.accountId = accountId
            self.authMethod = authMethod
            self.host = host
            self.password = password
            self.path = path
            self.port = port
            self.privateKey = privateKey
            self.region = region
            self.secret = secret
            self.username = username
        }
    }
}

extension Cloudflare.RealtimekitStorageConfig.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY": .key
            case "PASSWORD": .password
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .key: "KEY"
        case .password: "PASSWORD"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitStorageConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "azure": .azure
            case "digitalocean": .digitalocean
            case "gcs": .gcs
            case "sftp": .sftp
            case "cloudflare": .cloudflare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .azure: "azure"
        case .digitalocean: "digitalocean"
        case .gcs: "gcs"
        case .sftp: "sftp"
        case .cloudflare: "cloudflare"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitStorageConfig {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case key
        case password
        case other(String)
    }
}

extension Cloudflare.RealtimekitStorageConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case digitalocean
        case gcs
        case sftp
        case cloudflare
        case other(String)
    }
}

extension Cloudflare.RealtimekitStorageConfig: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "bucket": bucket as Any,
                "type": type as Any,
                "accessKey": accessKey.map { _ in "hidden" } as Any,
                "accountId": accountId as Any,
                "authMethod": authMethod as Any,
                "host": host as Any,
                "password": password.map { _ in "hidden" } as Any,
                "path": path as Any,
                "port": port as Any,
                "privateKey": privateKey.map { _ in "hidden" } as Any,
                "region": region as Any,
                "secret": secret.map { _ in "hidden" } as Any,
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitAudioConfig: Hashable, Sendable, JSON.Coded {
        public var channel: Cloudflare.RealtimekitAudioConfig.Channel?
        public var codec: Cloudflare.RealtimekitAudioConfig.CodecValue?
        public var exportFile: Bool?

        public init(channel: Cloudflare.RealtimekitAudioConfig.Channel? = nil, codec: Cloudflare.RealtimekitAudioConfig.CodecValue? = nil, exportFile: Bool? = nil) {
            self.channel = channel
            self.codec = codec
            self.exportFile = exportFile
        }
    }
}

extension Cloudflare.RealtimekitAudioConfig.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mono": .mono
            case "stereo": .stereo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mono: "mono"
        case .stereo: "stereo"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitAudioConfig.CodecValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MP3": .mp3
            case "AAC": .aac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp3: "MP3"
        case .aac: "AAC"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitAudioConfig {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mono
        case stereo
        case other(String)
    }
}

extension Cloudflare.RealtimekitAudioConfig {
    public enum CodecValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp3
        case aac
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitInteractiveConfig: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitRealtimekitBucketConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitLivestreamingConfig: Hashable, Sendable, JSON.Coded {
        public var rtmpUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(rtmpUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.rtmpUrl = rtmpUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitVideoConfig: Hashable, Sendable, JSON.Coded {
        public var codec: Cloudflare.RealtimekitVideoConfig.CodecValue?
        public var exportFile: Bool?
        public var height: Int64?
        public var watermark: Cloudflare.RealtimekitVideoConfig.Watermark?
        public var width: Int64?

        public init(
            codec: Cloudflare.RealtimekitVideoConfig.CodecValue? = nil,
            exportFile: Bool? = nil,
            height: Int64? = nil,
            watermark: Cloudflare.RealtimekitVideoConfig.Watermark? = nil,
            width: Int64? = nil
        ) {
            self.codec = codec
            self.exportFile = exportFile
            self.height = height
            self.watermark = watermark
            self.width = width
        }
    }
}

extension Cloudflare.RealtimekitVideoConfig.CodecValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "H264": .h264
            case "VP8": .vp8
            case "VP9": .vp9
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .h264: "H264"
        case .vp8: "VP8"
        case .vp9: "VP9"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitVideoConfig.Watermark.Position {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "left top": .leftTop
            case "right top": .rightTop
            case "left bottom": .leftBottom
            case "right bottom": .rightBottom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .leftTop: "left top"
        case .rightTop: "right top"
        case .leftBottom: "left bottom"
        case .rightBottom: "right bottom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitVideoConfig.Watermark {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case leftTop
        case rightTop
        case leftBottom
        case rightBottom
        case other(String)
    }
}

extension Cloudflare.RealtimekitVideoConfig.Watermark {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Size: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var width: Int64?

        public init(height: Int64? = nil, width: Int64? = nil) {
            self.height = height
            self.width = width
        }
    }
}

extension Cloudflare.RealtimekitVideoConfig {
    public enum CodecValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case h264
        case vp8
        case vp9
        case other(String)
    }
}

extension Cloudflare.RealtimekitVideoConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Watermark: Hashable, Sendable, JSON.Coded {
        public var position: Cloudflare.RealtimekitVideoConfig.Watermark.Position?
        public var size: Cloudflare.RealtimekitVideoConfig.Watermark.Size?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            position: Cloudflare.RealtimekitVideoConfig.Watermark.Position? = nil,
            size: Cloudflare.RealtimekitVideoConfig.Watermark.Size? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.position = position
            self.size = size
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitChatMessage: Hashable, Sendable, JSON.Coded {
        public var chatDownloadUrl: String
        public var chatDownloadUrlExpiry: String

        public init(chatDownloadUrl: String, chatDownloadUrlExpiry: String) {
            self.chatDownloadUrl = chatDownloadUrl
            self.chatDownloadUrlExpiry = chatDownloadUrlExpiry
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitTranscriptSummary: Hashable, Sendable, JSON.Coded {
        @Named("sessionId")
        public var sessionId: String
        @Named("summaryDownloadUrl")
        public var summaryDownloadUrl: String
        @Named("summaryDownloadUrlExpiry")
        public var summaryDownloadUrlExpiry: String

        public init(sessionId: String, summaryDownloadUrl: String, summaryDownloadUrlExpiry: String) {
            self.sessionId = sessionId
            self.summaryDownloadUrl = summaryDownloadUrl
            self.summaryDownloadUrlExpiry = summaryDownloadUrlExpiry
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitTranscript: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var transcriptDownloadUrl: String
        public var transcriptDownloadUrlExpiry: String

        public init(sessionId: String, transcriptDownloadUrl: String, transcriptDownloadUrlExpiry: String) {
            self.sessionId = sessionId
            self.transcriptDownloadUrl = transcriptDownloadUrl
            self.transcriptDownloadUrlExpiry = transcriptDownloadUrlExpiry
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitWebhookEventsSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.RealtimekitWebhookEventsSuccessResponse.Data]
        public var success: Bool

        public init(data: [Cloudflare.RealtimekitWebhookEventsSuccessResponse.Data], success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension Cloudflare.RealtimekitWebhookEventsSuccessResponse.Data {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "meeting.started": .meetingStarted
            case "meeting.ended": .meetingEnded
            case "meeting.participantJoined": .meetingParticipantJoined
            case "meeting.participantLeft": .meetingParticipantLeft
            case "meeting.chatSynced": .meetingChatSynced
            case "recording.statusUpdate": .recordingStatusUpdate
            case "livestreaming.statusUpdate": .livestreamingStatusUpdate
            case "meeting.transcript": .meetingTranscript
            case "meeting.summary": .meetingSummary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .meetingStarted: "meeting.started"
        case .meetingEnded: "meeting.ended"
        case .meetingParticipantJoined: "meeting.participantJoined"
        case .meetingParticipantLeft: "meeting.participantLeft"
        case .meetingChatSynced: "meeting.chatSynced"
        case .recordingStatusUpdate: "recording.statusUpdate"
        case .livestreamingStatusUpdate: "livestreaming.statusUpdate"
        case .meetingTranscript: "meeting.transcript"
        case .meetingSummary: "meeting.summary"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitWebhookEventsSuccessResponse {
    public enum Data: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case meetingStarted
        case meetingEnded
        case meetingParticipantJoined
        case meetingParticipantLeft
        case meetingChatSynced
        case recordingStatusUpdate
        case livestreamingStatusUpdate
        case meetingTranscript
        case meetingSummary
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportsError: Hashable, Sendable, JSON.Coded {
        public var code: Double
        public var message: String

        public init(code: Double, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportsMessage: Hashable, Sendable, JSON.Coded {
        public var code: Double
        public var message: String

        public init(code: Double, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ReportsAccountIndustrySingleResponse: Hashable, Sendable, JSON.Coded {
        public var industry: Cloudflare.ReportsAccountIndustrySingleResponse.Industry
        public var unlockTime: String?

        public init(industry: Cloudflare.ReportsAccountIndustrySingleResponse.Industry, unlockTime: String? = nil) {
            self.industry = industry
            self.unlockTime = unlockTime
        }
    }
}

extension Cloudflare.ReportsAccountIndustrySingleResponse.Industry {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unknown")].contains(json) { return .unknown(try String.coder.parse(json: json)) }
                if json.isString && [.string("unsupported")].contains(json) { return .unsupported(try String.coder.parse(json: json)) }
                if json.isString && [.string("accounting")].contains(json) { return .accounting(try String.coder.parse(json: json)) }
                if json.isString && [.string("adult_entertainment")].contains(json) { return .adultEntertainment(try String.coder.parse(json: json)) }
                if json.isString && [.string("agriculture")].contains(json) { return .agriculture(try String.coder.parse(json: json)) }
                if json.isString && [.string("airlines_aviation_aerospace")].contains(json) { return .airlinesAviationAerospace(try String.coder.parse(json: json)) }
                if json.isString && [.string("animation_design")].contains(json) { return .animationDesign(try String.coder.parse(json: json)) }
                if json.isString && [.string("apparel_fashion")].contains(json) { return .apparelFashion(try String.coder.parse(json: json)) }
                if json.isString && [.string("architecture_planning")].contains(json) { return .architecturePlanning(try String.coder.parse(json: json)) }
                if json.isString && [.string("automotive")].contains(json) { return .automotive(try String.coder.parse(json: json)) }
                if json.isString && [.string("banking_financial_services")].contains(json) { return .bankingFinancialServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("broadcast_media")].contains(json) { return .broadcastMedia(try String.coder.parse(json: json)) }
                if json.isString && [.string("building_materials_construction")].contains(json) { return .buildingMaterialsConstruction(try String.coder.parse(json: json)) }
                if json.isString && [.string("business_services_supplies_equipment")].contains(json) { return .businessServicesSuppliesEquipment(try String.coder.parse(json: json)) }
                if json.isString && [.string("computer_hardware")].contains(json) { return .computerHardware(try String.coder.parse(json: json)) }
                if json.isString && [.string("computer_software")].contains(json) { return .computerSoftware(try String.coder.parse(json: json)) }
                if json.isString && [.string("construction_civil_engineering")].contains(json) { return .constructionCivilEngineering(try String.coder.parse(json: json)) }
                if json.isString && [.string("consumer_electronics")].contains(json) { return .consumerElectronics(try String.coder.parse(json: json)) }
                if json.isString && [.string("consumer_goods")].contains(json) { return .consumerGoods(try String.coder.parse(json: json)) }
                if json.isString && [.string("consumer_services")].contains(json) { return .consumerServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("cosmetics")].contains(json) { return .cosmetics(try String.coder.parse(json: json)) }
                if json.isString && [.string("cryptocurrency")].contains(json) { return .cryptocurrency(try String.coder.parse(json: json)) }
                if json.isString && [.string("cyber_security")].contains(json) { return .cyberSecurity(try String.coder.parse(json: json)) }
                if json.isString && [.string("defense_space")].contains(json) { return .defenseSpace(try String.coder.parse(json: json)) }
                if json.isString && [.string("e_learning")].contains(json) { return .eLearning(try String.coder.parse(json: json)) }
                if json.isString && [.string("education_academia")].contains(json) { return .educationAcademia(try String.coder.parse(json: json)) }
                if json.isString && [.string("education_management")].contains(json) { return .educationManagement(try String.coder.parse(json: json)) }
                if json.isString && [.string("entertainment")].contains(json) { return .entertainment(try String.coder.parse(json: json)) }
                if json.isString && [.string("environmental_services")].contains(json) { return .environmentalServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("events_services")].contains(json) { return .eventsServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("facilities_services")].contains(json) { return .facilitiesServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("fine_art_luxury_goods_jewelry")].contains(json) { return .fineArtLuxuryGoodsJewelry(try String.coder.parse(json: json)) }
                if json.isString && [.string("food_beverage")].contains(json) { return .foodBeverage(try String.coder.parse(json: json)) }
                if json.isString && [.string("furniture")].contains(json) { return .furniture(try String.coder.parse(json: json)) }
                if json.isString && [.string("gambling_casinos")].contains(json) { return .gamblingCasinos(try String.coder.parse(json: json)) }
                if json.isString && [.string("gaming")].contains(json) { return .gaming(try String.coder.parse(json: json)) }
                if json.isString && [.string("government")].contains(json) { return .government(try String.coder.parse(json: json)) }
                if json.isString && [.string("health_wellness_fitness")].contains(json) { return .healthWellnessFitness(try String.coder.parse(json: json)) }
                if json.isString && [.string("holding_companies_conglomerates")].contains(json) { return .holdingCompaniesConglomerates(try String.coder.parse(json: json)) }
                if json.isString && [.string("human_resources_staffing_recruiting")].contains(json) { return .humanResourcesStaffingRecruiting(try String.coder.parse(json: json)) }
                if json.isString && [.string("information_technology_services")].contains(json) { return .informationTechnologyServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("insurance")].contains(json) { return .insurance(try String.coder.parse(json: json)) }
                if json.isString && [.string("international_public_affairs")].contains(json) { return .internationalPublicAffairs(try String.coder.parse(json: json)) }
                if json.isString && [.string("international_trade_development")].contains(json) { return .internationalTradeDevelopment(try String.coder.parse(json: json)) }
                if json.isString && [.string("internet")].contains(json) { return .internet(try String.coder.parse(json: json)) }
                if json.isString && [.string("investment_management")].contains(json) { return .investmentManagement(try String.coder.parse(json: json)) }
                if json.isString && [.string("law_firms_legal_services")].contains(json) { return .lawFirmsLegalServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("leisure_travel_tourism")].contains(json) { return .leisureTravelTourism(try String.coder.parse(json: json)) }
                if json.isString && [.string("logistics_supply_chain_import_export")].contains(json) { return .logisticsSupplyChainImportExport(try String.coder.parse(json: json)) }
                if json.isString && [.string("management_consulting")].contains(json) { return .managementConsulting(try String.coder.parse(json: json)) }
                if json.isString && [.string("manufacturing_machinery_technology_engineering")].contains(json) {
                    return .manufacturingMachineryTechnologyEngineering(try String.coder.parse(json: json))
                }
                if json.isString && [.string("maritime")].contains(json) { return .maritime(try String.coder.parse(json: json)) }
                if json.isString && [.string("market_research")].contains(json) { return .marketResearch(try String.coder.parse(json: json)) }
                if json.isString && [.string("marketing_advertising")].contains(json) { return .marketingAdvertising(try String.coder.parse(json: json)) }
                if json.isString && [.string("media_production_publishing")].contains(json) { return .mediaProductionPublishing(try String.coder.parse(json: json)) }
                if json.isString && [.string("medical_devices_healthcare_software_services")].contains(json) { return .medicalDevicesHealthcareSoftwareServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("medical_practices_clinics_hospitals_health_care")].contains(json) {
                    return .medicalPracticesClinicsHospitalsHealthCare(try String.coder.parse(json: json))
                }
                if json.isString && [.string("military_law_enforcement")].contains(json) { return .militaryLawEnforcement(try String.coder.parse(json: json)) }
                if json.isString && [.string("mining_minerals_metals")].contains(json) { return .miningMineralsMetals(try String.coder.parse(json: json)) }
                if json.isString && [.string("motion_pictures_and_film")].contains(json) { return .motionPicturesAndFilm(try String.coder.parse(json: json)) }
                if json.isString && [.string("museums_libraries")].contains(json) { return .museumsLibraries(try String.coder.parse(json: json)) }
                if json.isString && [.string("music_art")].contains(json) { return .musicArt(try String.coder.parse(json: json)) }
                if json.isString && [.string("newspapers")].contains(json) { return .newspapers(try String.coder.parse(json: json)) }
                if json.isString && [.string("nonprofit")].contains(json) { return .nonprofit(try String.coder.parse(json: json)) }
                if json.isString && [.string("oil_energy_utilities_waste")].contains(json) { return .oilEnergyUtilitiesWaste(try String.coder.parse(json: json)) }
                if json.isString && [.string("organizations_local_business")].contains(json) { return .organizationsLocalBusiness(try String.coder.parse(json: json)) }
                if json.isString && [.string("outsourcing_offshoring")].contains(json) { return .outsourcingOffshoring(try String.coder.parse(json: json)) }
                if json.isString && [.string("pharmaceuticals_biotechnology_alternative_medicine")].contains(json) {
                    return .pharmaceuticalsBiotechnologyAlternativeMedicine(try String.coder.parse(json: json))
                }
                if json.isString && [.string("photographic_optical_equipment")].contains(json) { return .photographicOpticalEquipment(try String.coder.parse(json: json)) }
                if json.isString && [.string("political_organization")].contains(json) { return .politicalOrganization(try String.coder.parse(json: json)) }
                if json.isString && [.string("print_digital_media")].contains(json) { return .printDigitalMedia(try String.coder.parse(json: json)) }
                if json.isString && [.string("professional_training_coaching")].contains(json) { return .professionalTrainingCoaching(try String.coder.parse(json: json)) }
                if json.isString && [.string("real_estate")].contains(json) { return .realEstate(try String.coder.parse(json: json)) }
                if json.isString && [.string("religious_institutions")].contains(json) { return .religiousInstitutions(try String.coder.parse(json: json)) }
                if json.isString && [.string("renewables_environment")].contains(json) { return .renewablesEnvironment(try String.coder.parse(json: json)) }
                if json.isString && [.string("research_think_tanks")].contains(json) { return .researchThinkTanks(try String.coder.parse(json: json)) }
                if json.isString && [.string("restaurants")].contains(json) { return .restaurants(try String.coder.parse(json: json)) }
                if json.isString && [.string("retail")].contains(json) { return .retail(try String.coder.parse(json: json)) }
                if json.isString && [.string("security_services_investigations")].contains(json) { return .securityServicesInvestigations(try String.coder.parse(json: json)) }
                if json.isString && [.string("social_impact_and_community_services")].contains(json) { return .socialImpactAndCommunityServices(try String.coder.parse(json: json)) }
                if json.isString && [.string("sporting_goods")].contains(json) { return .sportingGoods(try String.coder.parse(json: json)) }
                if json.isString && [.string("supermarkets_groceries")].contains(json) { return .supermarketsGroceries(try String.coder.parse(json: json)) }
                if json.isString && [.string("telecommunications_service_providers_and_carriers")].contains(json) {
                    return .telecommunicationsServiceProvidersAndCarriers(try String.coder.parse(json: json))
                }
                if json.isString && [.string("transportation_shipping_packaging_delivery")].contains(json) { return .transportationShippingPackagingDelivery(try String.coder.parse(json: json)) }
                if json.isString && [.string("travel_lodging_hospitality")].contains(json) { return .travelLodgingHospitality(try String.coder.parse(json: json)) }
                if json.isString && [.string("wholesale")].contains(json) { return .wholesale(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unknown(let value): try String.coder.json(value)
                case .unsupported(let value): try String.coder.json(value)
                case .accounting(let value): try String.coder.json(value)
                case .adultEntertainment(let value): try String.coder.json(value)
                case .agriculture(let value): try String.coder.json(value)
                case .airlinesAviationAerospace(let value): try String.coder.json(value)
                case .animationDesign(let value): try String.coder.json(value)
                case .apparelFashion(let value): try String.coder.json(value)
                case .architecturePlanning(let value): try String.coder.json(value)
                case .automotive(let value): try String.coder.json(value)
                case .bankingFinancialServices(let value): try String.coder.json(value)
                case .broadcastMedia(let value): try String.coder.json(value)
                case .buildingMaterialsConstruction(let value): try String.coder.json(value)
                case .businessServicesSuppliesEquipment(let value): try String.coder.json(value)
                case .computerHardware(let value): try String.coder.json(value)
                case .computerSoftware(let value): try String.coder.json(value)
                case .constructionCivilEngineering(let value): try String.coder.json(value)
                case .consumerElectronics(let value): try String.coder.json(value)
                case .consumerGoods(let value): try String.coder.json(value)
                case .consumerServices(let value): try String.coder.json(value)
                case .cosmetics(let value): try String.coder.json(value)
                case .cryptocurrency(let value): try String.coder.json(value)
                case .cyberSecurity(let value): try String.coder.json(value)
                case .defenseSpace(let value): try String.coder.json(value)
                case .eLearning(let value): try String.coder.json(value)
                case .educationAcademia(let value): try String.coder.json(value)
                case .educationManagement(let value): try String.coder.json(value)
                case .entertainment(let value): try String.coder.json(value)
                case .environmentalServices(let value): try String.coder.json(value)
                case .eventsServices(let value): try String.coder.json(value)
                case .facilitiesServices(let value): try String.coder.json(value)
                case .fineArtLuxuryGoodsJewelry(let value): try String.coder.json(value)
                case .foodBeverage(let value): try String.coder.json(value)
                case .furniture(let value): try String.coder.json(value)
                case .gamblingCasinos(let value): try String.coder.json(value)
                case .gaming(let value): try String.coder.json(value)
                case .government(let value): try String.coder.json(value)
                case .healthWellnessFitness(let value): try String.coder.json(value)
                case .holdingCompaniesConglomerates(let value): try String.coder.json(value)
                case .humanResourcesStaffingRecruiting(let value): try String.coder.json(value)
                case .informationTechnologyServices(let value): try String.coder.json(value)
                case .insurance(let value): try String.coder.json(value)
                case .internationalPublicAffairs(let value): try String.coder.json(value)
                case .internationalTradeDevelopment(let value): try String.coder.json(value)
                case .internet(let value): try String.coder.json(value)
                case .investmentManagement(let value): try String.coder.json(value)
                case .lawFirmsLegalServices(let value): try String.coder.json(value)
                case .leisureTravelTourism(let value): try String.coder.json(value)
                case .logisticsSupplyChainImportExport(let value): try String.coder.json(value)
                case .managementConsulting(let value): try String.coder.json(value)
                case .manufacturingMachineryTechnologyEngineering(let value): try String.coder.json(value)
                case .maritime(let value): try String.coder.json(value)
                case .marketResearch(let value): try String.coder.json(value)
                case .marketingAdvertising(let value): try String.coder.json(value)
                case .mediaProductionPublishing(let value): try String.coder.json(value)
                case .medicalDevicesHealthcareSoftwareServices(let value): try String.coder.json(value)
                case .medicalPracticesClinicsHospitalsHealthCare(let value): try String.coder.json(value)
                case .militaryLawEnforcement(let value): try String.coder.json(value)
                case .miningMineralsMetals(let value): try String.coder.json(value)
                case .motionPicturesAndFilm(let value): try String.coder.json(value)
                case .museumsLibraries(let value): try String.coder.json(value)
                case .musicArt(let value): try String.coder.json(value)
                case .newspapers(let value): try String.coder.json(value)
                case .nonprofit(let value): try String.coder.json(value)
                case .oilEnergyUtilitiesWaste(let value): try String.coder.json(value)
                case .organizationsLocalBusiness(let value): try String.coder.json(value)
                case .outsourcingOffshoring(let value): try String.coder.json(value)
                case .pharmaceuticalsBiotechnologyAlternativeMedicine(let value): try String.coder.json(value)
                case .photographicOpticalEquipment(let value): try String.coder.json(value)
                case .politicalOrganization(let value): try String.coder.json(value)
                case .printDigitalMedia(let value): try String.coder.json(value)
                case .professionalTrainingCoaching(let value): try String.coder.json(value)
                case .realEstate(let value): try String.coder.json(value)
                case .religiousInstitutions(let value): try String.coder.json(value)
                case .renewablesEnvironment(let value): try String.coder.json(value)
                case .researchThinkTanks(let value): try String.coder.json(value)
                case .restaurants(let value): try String.coder.json(value)
                case .retail(let value): try String.coder.json(value)
                case .securityServicesInvestigations(let value): try String.coder.json(value)
                case .socialImpactAndCommunityServices(let value): try String.coder.json(value)
                case .sportingGoods(let value): try String.coder.json(value)
                case .supermarketsGroceries(let value): try String.coder.json(value)
                case .telecommunicationsServiceProvidersAndCarriers(let value): try String.coder.json(value)
                case .transportationShippingPackagingDelivery(let value): try String.coder.json(value)
                case .travelLodgingHospitality(let value): try String.coder.json(value)
                case .wholesale(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ReportsAccountIndustrySingleResponse {
    public enum Industry: Hashable, Sendable, JSON.Coded {
        indirect case unknown(String)
        indirect case unsupported(String)
        indirect case accounting(String)
        indirect case adultEntertainment(String)
        indirect case agriculture(String)
        indirect case airlinesAviationAerospace(String)
        indirect case animationDesign(String)
        indirect case apparelFashion(String)
        indirect case architecturePlanning(String)
        indirect case automotive(String)
        indirect case bankingFinancialServices(String)
        indirect case broadcastMedia(String)
        indirect case buildingMaterialsConstruction(String)
        indirect case businessServicesSuppliesEquipment(String)
        indirect case computerHardware(String)
        indirect case computerSoftware(String)
        indirect case constructionCivilEngineering(String)
        indirect case consumerElectronics(String)
        indirect case consumerGoods(String)
        indirect case consumerServices(String)
        indirect case cosmetics(String)
        indirect case cryptocurrency(String)
        indirect case cyberSecurity(String)
        indirect case defenseSpace(String)
        indirect case eLearning(String)
        indirect case educationAcademia(String)
        indirect case educationManagement(String)
        indirect case entertainment(String)
        indirect case environmentalServices(String)
        indirect case eventsServices(String)
        indirect case facilitiesServices(String)
        indirect case fineArtLuxuryGoodsJewelry(String)
        indirect case foodBeverage(String)
        indirect case furniture(String)
        indirect case gamblingCasinos(String)
        indirect case gaming(String)
        indirect case government(String)
        indirect case healthWellnessFitness(String)
        indirect case holdingCompaniesConglomerates(String)
        indirect case humanResourcesStaffingRecruiting(String)
        indirect case informationTechnologyServices(String)
        indirect case insurance(String)
        indirect case internationalPublicAffairs(String)
        indirect case internationalTradeDevelopment(String)
        indirect case internet(String)
        indirect case investmentManagement(String)
        indirect case lawFirmsLegalServices(String)
        indirect case leisureTravelTourism(String)
        indirect case logisticsSupplyChainImportExport(String)
        indirect case managementConsulting(String)
        indirect case manufacturingMachineryTechnologyEngineering(String)
        indirect case maritime(String)
        indirect case marketResearch(String)
        indirect case marketingAdvertising(String)
        indirect case mediaProductionPublishing(String)
        indirect case medicalDevicesHealthcareSoftwareServices(String)
        indirect case medicalPracticesClinicsHospitalsHealthCare(String)
        indirect case militaryLawEnforcement(String)
        indirect case miningMineralsMetals(String)
        indirect case motionPicturesAndFilm(String)
        indirect case museumsLibraries(String)
        indirect case musicArt(String)
        indirect case newspapers(String)
        indirect case nonprofit(String)
        indirect case oilEnergyUtilitiesWaste(String)
        indirect case organizationsLocalBusiness(String)
        indirect case outsourcingOffshoring(String)
        indirect case pharmaceuticalsBiotechnologyAlternativeMedicine(String)
        indirect case photographicOpticalEquipment(String)
        indirect case politicalOrganization(String)
        indirect case printDigitalMedia(String)
        indirect case professionalTrainingCoaching(String)
        indirect case realEstate(String)
        indirect case religiousInstitutions(String)
        indirect case renewablesEnvironment(String)
        indirect case researchThinkTanks(String)
        indirect case restaurants(String)
        indirect case retail(String)
        indirect case securityServicesInvestigations(String)
        indirect case socialImpactAndCommunityServices(String)
        indirect case sportingGoods(String)
        indirect case supermarketsGroceries(String)
        indirect case telecommunicationsServiceProvidersAndCarriers(String)
        indirect case transportationShippingPackagingDelivery(String)
        indirect case travelLodgingHospitality(String)
        indirect case wholesale(String)
        case other(JSON)
    }
}
