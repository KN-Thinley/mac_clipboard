//
//  ContentView.swift
//  Clipboard
//
//  Created by KN Thinley on 6/21/25.
//

import SwiftUI

struct ContentView: View {
  @StateObject private var watcher = ClipboardWatcher()
  @State private var filter = ""

  var filtered: [String] {
    filter.isEmpty ? watcher.history : watcher.history.filter { $0.localizedCaseInsensitiveContains(filter) }
  }

  var body: some View {
    VStack {
      TextField("Search…", text: $filter)
        .textFieldStyle(RoundedBorderTextFieldStyle())
        .padding()
      List(filtered, id: \.self) { item in
        Button(item, action: { watcher.copyToClipboard(item) })
      }
    }
    .onChange(of: watcher.history) { watcher.saveHistory() }
  }
}

