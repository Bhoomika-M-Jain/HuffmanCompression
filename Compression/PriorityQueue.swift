//
//  PriorityQueue.swift
//  Compression
//
//  Created by Bhoomika m jain on 22/07/26.
//

import Foundation

protocol Prioritizable: Comparable {
    var frequency: Int {get}
}

class PriorityQueue <T: Prioritizable> {
    private var heap: [T] = []
    var isEmpty: Bool {
        return heap.isEmpty
    }
    var count: Int {
        return heap.count
    }
    
    func enqueue(_ element: T) {
        heap.append(element)
        heapifyUp()
    }
    
    func dequeue() -> T? {
        if heap.isEmpty {
            return nil
        }
        if heap.count == 1 {
            return heap.removeFirst()
        }
        heap.swapAt(0, heap.count - 1)
        let dequeue = heap.removeLast()
        heapifyDown()
        return dequeue
    }
    
    private func heapifyUp() {
        var childIndex = heap.count - 1
        var parentIndex = (childIndex - 1) / 2
        
        while childIndex > 0 && heap[childIndex].frequency < heap[parentIndex].frequency {
            heap.swapAt(childIndex, parentIndex)
            childIndex = parentIndex
            parentIndex = (childIndex - 1) / 2
        }
    }
    
    private func heapifyDown() {
        var parentIndex = 0
        
        while true {
            let leftchildIndex = 2 * parentIndex + 1
            let rightchildIndex = 2 * parentIndex + 2
            var smallestIndex = parentIndex
            
            if leftchildIndex < heap.count && heap[leftchildIndex].frequency < heap[smallestIndex].frequency {
                smallestIndex = leftchildIndex
            }
            if rightchildIndex < heap.count && heap[rightchildIndex].frequency < heap[smallestIndex].frequency {
                smallestIndex = rightchildIndex
            }
            if smallestIndex == parentIndex {return}
            
            heap.swapAt(parentIndex, smallestIndex)
            parentIndex = smallestIndex
        }
    }
}
