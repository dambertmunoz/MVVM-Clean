//
//  NetworkError.swift
//  ExampleViewController
//
//  Created by Dambert Louis Munoz Santillana on 18/03/22.
//

import Foundation

enum NetworkError: Error {
    case badURL
    case requestFailed(Error)
    case badDecodable
}
