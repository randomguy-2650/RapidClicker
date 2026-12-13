import AppKit
import SwiftUI

struct FullWidthSegmentedPicker: NSViewRepresentable {
    let options: [String]

    @Binding var selection: Int

    func makeNSView(context: Context) -> NSSegmentedControl {
        let control = NSSegmentedControl(
            labels: options,
            trackingMode: .selectOne,
            target: context.coordinator,
            action: #selector(Coordinator.changed(_:))
        )

        control.segmentDistribution = .fillEqually
        control.setContentHuggingPriority(.defaultLow, for: .horizontal)
        control.selectedSegment = selection

        return control
    }

    func updateNSView(_ nsView: NSSegmentedControl, context: Context) {
        for (index, title) in options.enumerated()

        where index < nsView.segmentCount {
            if nsView.label(forSegment: index) != title {
                nsView.setLabel(title, forSegment: index)
            }
        }

        if nsView.selectedSegment != selection {
            nsView.selectedSegment = selection
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(selection: $selection)
    }

    final class Coordinator: NSObject {
        @Binding var selection: Int

        init(selection: Binding<Int>) {
            _selection = selection
        }

        @objc func changed(_ sender: NSSegmentedControl) {
            selection = sender.selectedSegment
        }
    }
}
