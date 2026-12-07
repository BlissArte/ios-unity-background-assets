//
//  String.swift
//  Background Assets Wrapper
//
//  Created by Gabriel Jacoby-Cooper on 4/20/26.
//  Copyright © 2026 Apple. All rights reserved.
//

private import Darwin
private import Foundation

extension String {
	
	var cStringCopy: UnsafeMutablePointer<CChar> {
		let cString = UnsafeMutablePointer<CChar>.allocate(capacity: self.utf8CString.count)
		cString.initialize(from: Array(self.utf8CString), count: self.utf8CString.count)
		return cString
	}
	
}

// BlissArte patch: the wrapper builds with Swift availability checking off so that it loads below iOS 26, which also
// turns every #available condition into true. This checks the running OS version for real.
func osVersionIsAtLeast(_ major: Int, _ minor: Int = 0) -> Bool {
	ProcessInfo.processInfo.isOperatingSystemAtLeast(OperatingSystemVersion(majorVersion: major, minorVersion: minor, patchVersion: 0))
}
