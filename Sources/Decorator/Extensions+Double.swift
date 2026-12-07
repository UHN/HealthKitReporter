//
//  Extensions+Double.swift
//  HealthKitReporter
//
//  Created by Victor on 30.09.20.
//

import Foundation

public extension Double {
    var asDate: Date {
        return Date(timeIntervalSince1970: self)
    }
    var secondsSince1970: Double {
        return (self / 1000)
    }
}
extension Double {
    /// These seconds since 1970 as an ISO 8601 date in UTC with whole seconds, e.g. "2021-07-21T16:26:40Z"
    var asISO8601: String {
        return ISO8601DateFormatter().string(from: asDate)
    }
    /// Throws when `end` comes before this start timestamp; HealthKit raises for such intervals
    func checkInterval(to end: Double?) throws {
        guard let end = end, end < self else {
            return
        }
        throw HealthKitError.invalidValue("End \(end) is before start \(self)")
    }
}
