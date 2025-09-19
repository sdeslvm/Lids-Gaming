import Foundation
import SwiftUI

struct LidsEntryScreen: View {
    @StateObject private var loader: LidsWebLoader

    init(loader: LidsWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            LidsWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                LidsProgressIndicator(value: percent)
            case .failure(let err):
                LidsErrorIndicator(err: err)
            case .noConnection:
                LidsOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct LidsProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            LidsLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct LidsErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct LidsOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
