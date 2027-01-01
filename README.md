# Huffman Coding – Lossless Data Compression

This project implements Huffman Encoding and Decoding in Swift to perform lossless data compression using variable-length binary codes. It reduces file size by assigning shorter codes to frequently occurring characters and longer codes to less frequent ones.

## Features

- Lossless data compression and decompression.
- Frequency-based Huffman coding.
- Custom Min-Heap Priority Queue implementation.
- Huffman Tree construction and traversal.
- Binary encoding and decoding.
- Efficient use of dictionaries and binary trees.
- Verifies decompressed data against the original input.

## Technologies Used

- **Language:** Swift
- **Concepts:** Data Structures & Algorithms
- **Data Structures:** Binary Tree, Min-Heap, Dictionary, Priority Queue
- **Techniques:** Bit Manipulation, Binary Encoding

## Project Structure

| File                    | Description                                              |
| ----------------------- | -------------------------------------------------------- |
| `main.swift`            | Entry point for executing compression and decompression. |
| `HuffmanCode.swift`     | Implements Huffman encoding and decoding logic.          |
| `ByteHuffmanTree.swift` | Builds and traverses the Huffman Tree.                   |
| `PriorityQueue.swift`   | Implements a custom Min-Heap priority queue.             |

## How It Works

### Step-by-Step Compression & Decompression Flow

#### 1. Read File
- Load the input file using `Data(contentsOf:)`.

#### 2. Count Frequencies
- Count how many times each byte appears in the file.
- Store the frequency in a dictionary: `[UInt8: Int]`.

#### 3. Build Huffman Tree
- Use a Min-Heap to combine the two nodes with the lowest frequencies into a binary tree.
- Each leaf node represents a byte symbol.

#### 4. Generate Huffman Codes
- Traverse the tree using **pre-order traversal**.
- Assign `0` for left traversal and `1` for right traversal.
- Generate a unique binary code for each symbol.

#### 5. Encode the Input
- Replace each byte in the original data with its corresponding Huffman code.
- Generate a binary bitstream (e.g., `"011011000..."`).

#### 6. Build Compressed File
- Pack the encoded bitstream into bytes.
- Add the required metadata, including padding information and the Huffman code table.
- Save the compressed data into a file.

#### 7. Decode the Compressed File
- Read the metadata and reconstruct the Huffman codes.
- Decode the packed bitstream to recover the original byte data.

#### 8. Save Decoded Output
- Write the decompressed data into an output file.
- Verify the result by comparing it with the original data using `Data == Data`.

## Algorithm Overview

Huffman Coding is a Greedy Algorithm that generates an optimal prefix-free binary code based on symbol frequencies.

Frequently occurring symbols receive shorter binary codes, while less frequent symbols receive longer codes, helping reduce the overall encoded size.

## Learning Outcomes

- Practical implementation of Data Structures & Algorithms in Swift.
- Understanding of Greedy Algorithms.
- Working with Binary Trees and Min-Heaps.
- Implementation of custom Priority Queues.
- Understanding binary encoding and decoding.
- Applying lossless data compression techniques.

## Author

**Bhoomika M Jain**

Built as a learning project to explore Data Structures, Algorithms and lossless data compression using Swift.
