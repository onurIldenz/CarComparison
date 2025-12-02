//
//  ComparisonRow.swift
//  CarComparison
//
//  Created by Onur İldeniz on 27.11.2025.
//
import SwiftUI

struct ComparisonRow: View {
    var title: String
    var left: String
    var right: String

    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .frame(width: 100, alignment: .leading)

            Spacer()

            Text(left)
                .frame(width: 100, alignment: .center)

            Text(right)
                .frame(width: 100, alignment: .trailing)
        }
        .padding(.vertical, 4)
    }
}
