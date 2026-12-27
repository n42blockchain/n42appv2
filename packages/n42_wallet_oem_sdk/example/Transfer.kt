import com.google.gson.Gson

data class Transfer(
    val requestId: String,
    val chainId: Long,
    val asset: String,
    val recipient: String,
    val amountBaseUnits: String,
    val memo: String?
)

fun main() {
    val request = Transfer(
        requestId = "checkout-0001", chainId = 94,
        asset = "0x1111111111111111111111111111111111111111",
        recipient = "0x2222222222222222222222222222222222222222",
        amountBaseUnits = "9007199254740993", memo = "Invoice 42"
    )
    println(Gson().toJson(request))
}
