//
//  Extensions+String.swift
//  HealthKitReporter
//
//  Created by Victor on 25.09.20.
//

import Foundation

/// Every wrapped **ObjectType** available on the current OS, keyed by its HealthKit identifier
private let objectTypesByIdentifier: [String: ObjectType] = {
    let types: [[ObjectType]] = [
        QuantityType.allCases,
        CategoryType.allCases,
        CharacteristicType.allCases,
        SeriesType.allCases,
        CorrelationType.allCases,
        DocumentType.allCases,
        ActivitySummaryType.allCases,
        WorkoutType.allCases,
        ElectrocardiogramType.allCases,
        ClinicalType.allCases,
        VisionPrescriptionType.allCases,
        AudiogramType.allCases,
        StateOfMindType.allCases,
        ScoredAssessmentType.allCases,
        MedicationType.allCases
    ]
    return Dictionary(
        types.joined().compactMap { type in
            type.hkObjectType.map { ($0.identifier, type) }
        },
        uniquingKeysWith: { first, _ in first }
    )
}()

public extension String {
    @available(*, deprecated, message: "Not HealthKit specific; will be removed from the public API")
    var integer: Int? {
        return Int(self)
    }
    @available(*, deprecated, message: "Not HealthKit specific; will be removed from the public API")
    var double: Double? {
        return Double(self)
    }
    @available(*, deprecated, message: "Not HealthKit specific; will be removed from the public API")
    var boolean: Bool {
        return (self as NSString).boolValue
    }
    /// The wrapped **ObjectType** with this HealthKit identifier, or nil
    var objectType: ObjectType? {
        return objectTypesByIdentifier[self]
    }

    func asDate(
        format: String,
        timezone: TimeZone = TimeZone.current
    ) -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = format
        dateFormatter.timeZone = timezone
        let date = dateFormatter.date(from: self)
        return date
    }
}
extension String {
    /// Seconds since 1970 of this ISO 8601 date, with or without fractional seconds, or nil
    var iso8601Timestamp: Double? {
        let formatter = ISO8601DateFormatter()
        if let date = formatter.date(from: self) {
            return date.timeIntervalSince1970
        }
        // Dart and JavaScript write fractional seconds, which the default options reject
        formatter.formatOptions.insert(.withFractionalSeconds)
        return formatter.date(from: self)?.timeIntervalSince1970
    }
}
