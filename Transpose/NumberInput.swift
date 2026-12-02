//
//  NumberInput.swift
//  Transpose
//
//  Created by BAproduction on 12/2/26.
//

import SwiftUI

struct NumberInput: View {
    let title: String
    @Binding var value: Int
    var range: ClosedRange<Int> = 0...100
    var step: Int = 1

    var body: some View {
        HStack(spacing: 10) {
            Text("\($value.wrappedValue)")
                .frame(width: 27, alignment: .leading)
            Stepper(title, value: $value, in: range, step: step)
                .fixedSize()
                .labelsHidden()
                .controlSize(.small)
        }
        .padding(.leading, 11)
        .padding(.trailing, 6)
        .padding(.vertical, 5)
        .textFieldStyle(.plain)
        .background(.background, in: .rect(cornerRadius: 6))
    }

    private func clamp(_ n: Int) -> Int {
        min(range.upperBound, max(range.lowerBound, n))
    }
}
