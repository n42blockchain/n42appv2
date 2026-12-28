import Foundation

struct Transfer: Encodable {
    let requestId: String
    let chainId: Int
    let asset: String
    let recipient: String
    let amountBaseUnits: String
    let memo: String?
}

let request = Transfer(
    requestId: "checkout-0001", chainId: 94,
    asset: "0x1111111111111111111111111111111111111111",
    recipient: "0x2222222222222222222222222222222222222222",
    amountBaseUnits: "9007199254740993", memo: "Invoice 42"
)
FileHandle.standardOutput.write(try JSONEncoder().encode(request))
