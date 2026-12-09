import SwiftUI
import AdSupport
import AppTrackingTransparency

struct ContentView: View {
    @State private var idfa: String = ""
    @State private var status: ATTrackingManager.AuthorizationStatus = .notDetermined
    @State private var copied = false

    private var isZeroIDFA: Bool {
        idfa.isEmpty || idfa == "00000000-0000-0000-0000-000000000000"
    }

    var body: some View {
        VStack(spacing: 24) {
            Text("IDFA")
                .font(.title2.bold())

            if status == .notDetermined {
                Text("広告識別子（IDFA）を表示するには、トラッキングの許可が必要です。")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                Button("許可を求める") {
                    requestTracking()
                }
                .buttonStyle(.borderedProminent)
            } else if isZeroIDFA {
                Text("00000000-0000-0000-0000-000000000000")
                    .font(.system(.body, design: .monospaced))
                    .foregroundStyle(.secondary)
                Text("トラッキングが許可されていないため、IDFA はゼロで表示されています。設定アプリの「プライバシーとセキュリティ ＞ トラッキング」でこのアプリを許可してから開き直してください。")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                Button("再読み込み") {
                    refresh()
                }
                .buttonStyle(.bordered)
            } else {
                Text(idfa)
                    .font(.system(.body, design: .monospaced))
                    .multilineTextAlignment(.center)
                    .textSelection(.enabled)
                Button(copied ? "コピー済み" : "コピーする") {
                    UIPasteboard.general.string = idfa
                    copied = true
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding(24)
        .onAppear { refresh() }
    }

    private func refresh() {
        status = ATTrackingManager.trackingAuthorizationStatus
        idfa = ASIdentifierManager.shared().advertisingIdentifier.uuidString
        copied = false
    }

    private func requestTracking() {
        ATTrackingManager.requestTrackingAuthorization { _ in
            DispatchQueue.main.async {
                refresh()
            }
        }
    }
}
