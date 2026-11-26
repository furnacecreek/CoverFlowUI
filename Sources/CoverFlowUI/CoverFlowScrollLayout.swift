struct CoverFlowScrollLayout {
    let metrics: CoverFlowLayout
    let count: Int
    let step: Double

    init(metrics: CoverFlowLayout, count: Int, displayScale: Double) {
        self.metrics = metrics
        self.count = count
        // Give the native scroll view an exact backing-pixel destination for every cover.
        self.step = (metrics.scrollStep * displayScale).rounded() / displayScale
    }

    var maximumOffset: Double { self.offset(for: max(0, self.count - 1)) }
    var contentWidth: Double { Double(self.metrics.viewport.width) + self.maximumOffset }

    func offset(for index: Int) -> Double {
        Double(index) * self.step
    }

    func clampedOffset(_ offset: Double) -> Double {
        min(max(0, offset), self.maximumOffset)
    }

    func nearestIndex(at offset: Double) -> Int {
        Int(self.position(at: offset).rounded())
    }

    func position(at offset: Double) -> Double {
        self.clampedOffset(offset) / self.step
    }
}
