//
//  Bootstrap.swift
//  Sileo
//
//  Created by Amy While on 15/04/2023.
//  Copyright © 2023 Sileo Team. All rights reserved.
//

import Foundation

enum Bootstrap: String, Codable {
    
    // Not every roothide jailbreak ships /.procursus_strapped, so ask libroothide itself:
    // jbroot("/") only differs from "/" when running from inside a jbroot.
    static let roothide = jbroot("/") != "/"
    static let rootless = roothide||URL(fileURLWithPath: "/var/jb/.procursus_strapped").exists
    
    case procursus = "Procursus(roothide)"
    case xina = "Procursus/Xina"
    case elucubratus = "Bingner/Elucubratus"
    case electra = "Electra/Chimera"
    case unc0ver = "Unc0verstrap"
    
    init(jailbreak: Jailbreak) {
        switch jailbreak {
        case .electra: self = .electra
        case .chimera:
            if URL(fileURLWithPath: "/.procursus_strapped").exists {
                self = .procursus
            } else {
                self = .electra
            }
        case .unc0ver:
            if ProcessInfo.processInfo.operatingSystemVersion.majorVersion == 11 {
                self = .unc0ver
            } else {
                self = .elucubratus
            }
        case .xina15:
            self = .xina
        default:
            self = .procursus
        }
    }
    
}
