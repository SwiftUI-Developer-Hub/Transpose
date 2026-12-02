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
            TextField(title, value: $value, format: .number)
                .frame(width: 34)
                .multilineTextAlignment(.trailing)
                .onSubmit { value = clamp(value) }
                .onChange(of: value) { _, new in
                    if !range.contains(new) { value = clamp(new) }
                }
            Stepper(title, value: $value, in: range, step: step)
                .fixedSize()
                .labelsHidden()
                .controlSize(.small)
        }
        .padding(.vertical, 5)
        .textFieldStyle(.plain)
        .padding(.horizontal, 6)
        .background(.fill, in: .rect(cornerRadius: 6))
    }

    private func clamp(_ n: Int) -> Int {
        min(range.upperBound, max(range.lowerBound, n))
    }
}
