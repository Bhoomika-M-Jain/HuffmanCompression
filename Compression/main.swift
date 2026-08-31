//
//  main.swift
//  Compression
//
//  Created by Bhoomika m jain on 06/07/26.
//

import Foundation

let inputFilePath = "/Users/bhoomikamjain/myprojects/HCompression/HuffmanCompression/Compression/input.txt"

let compressedFilePath = "/Users/bhoomikamjain/myprojects/HCompression/HuffmanCompression/Compression/output_encoded.bhoomikamjain"

let decodedOutputPath = "/Users/bhoomikamjain/myprojects/HCompression/HuffmanCompression/Compression/output_decoded.text"


HuffmanCompressor.compress(inputFilePath: inputFilePath, outputCompressedPath: compressedFilePath)
HuffmanCompressor.decompress(compressedFilePath: compressedFilePath, outputFilePath: decodedOutputPath)


let originalSize = try! FileManager.default.attributesOfItem(atPath: inputFilePath)[.size] as! Int
let compressedSize = try! FileManager.default.attributesOfItem(atPath: compressedFilePath)[.size] as! Int


let compressionPercentage = (Double(originalSize - compressedSize) / Double(originalSize)) * 100
let spaceSaved = originalSize - compressedSize


let originalData = try! Data(contentsOf: URL(fileURLWithPath: inputFilePath))
let decodedData = try! Data(contentsOf: URL(fileURLWithPath: decodedOutputPath))
let verificationPassed = originalData == decodedData


print("Compression percentage: \(String(format: "%.2f", compressionPercentage))%")
print("Space Saved: \(spaceSaved)")
if verificationPassed {
    print("Verification: PASSED Original and decoded files are identical.")
} else {
    print("Verification: FAILED Original and decoded files are different.")
}




