import Foundation
import AppKit

class ClipboardWatcher: ObservableObject {
    @Published var history: [String] = []
    private var timer:Timer?
    private var lastChangeCount = NSPasteboard.general.changeCount
    private let maxItems = 50
    private let storageKey = "clipboardHistory"
    
    init(){loadHistory()}
    func startMonitoring() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            let pb = NSPasteboard.general
            if pb.changeCount != self.lastChangeCount{
                self.lastChangeCount = pb.changeCount
                if let newText = pb.string(forType: .string), !self.history.contains(newText){
                    DispatchQueue.main.async {
                        self.history.insert(newText, at: 0)
                    }
                }
            }
        }
    }
    
    func stopMonitoring(){
        timer?.invalidate()
        timer=nil
    }
    
    func copyToClipboard(_ text: String) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
    }
    
    func loadHistory(){
        if let arr = UserDefaults.standard.array(forKey: storageKey) as? [String] {
            history = arr
        }
    }
    
    func saveHistory(){
        UserDefaults.standard.set(history, forKey: storageKey)
    }

    
}
