//
//  ErrorHandling.swift
//  Compression
//
//  Created by Bhoomika m jain on 25/07/26.
//

import Foundation

public struct HuffmanCompressor {
    
    public static func compress(inputFilePath: String, outputCompressedPath: String) {
        do{
            let inputData = try Data(contentsOf: URL(fileURLWithPath: inputFilePath))
            print("Input file size: \(inputData.count) bytes")
            let huffman = HuffmanCode()
            let (encodedBits, codes) = huffman.encodeBytes(inputData)
            if let compressedData = huffman.compressToFile(encodedBits: encodedBits, codes: codes) {
                try compressedData.write(to: URL(fileURLWithPath: outputCompressedPath))
            }
        }catch{
            print(" Error: \(error.localizedDescription)")
        }
        
    }
    
    public static func decompress(compressedFilePath: String, outputFilePath: String) {
        do{
            let compressedData = try Data(contentsOf: URL(fileURLWithPath: compressedFilePath))
            print("Compressed file size: \(compressedData.count) bytes")
            let huffman = HuffmanCode()
            let (decodedBits, codes) = try huffman.extractFromCompressedFile(compressedData)
            let decodedData = huffman.decodeBits(decodedBits, codes: codes)
            try decodedData.write(to: URL(fileURLWithPath: outputFilePath))
        }catch{
            print(" Error: \(error.localizedDescription)")
        }
    }
        
}

