import Cocoa
import SwiftUI
import HotKey

@main
class AppDelegate: NSObject, NSApplicationDelegate {
  var statusItem: NSStatusItem!
  var popover = NSPopover()
    var hotKey: HotKey?
    

  func applicationDidFinishLaunching(_ aNotification: Notification) {
    let contentView = ContentView()
    popover.contentSize = NSSize(width: 300, height: 400)
    popover.behavior = .transient
    popover.contentViewController = NSHostingController(rootView: contentView)

    statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    if let btn = statusItem.button {
      btn.image = NSImage(systemSymbolName: "doc.on.clipboard", accessibilityDescription: "Clipboard")
      btn.action = #selector(togglePopover(_:))
    }
      
      hotKey = HotKey(key: .v, modifiers: [.command, .shift])
              hotKey?.keyDownHandler = { [weak self] in
                  DispatchQueue.main.async {
                      self?.togglePopover(nil)
                  }
              }
  }

  @objc func togglePopover(_ sender: Any?) {
    if popover.isShown {
      popover.performClose(sender)
    } else if let btn = statusItem.button {
      popover.show(relativeTo: btn.bounds, of: btn, preferredEdge: .minY)
      popover.contentViewController?.view.window?.becomeKey()
    }
  }
}


//
//  AppDelegate.swift
//  Clipboard
//
//  Created by KN Thinley on 6/21/25.
//

