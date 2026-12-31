package ai.n42.www

import org.junit.Assert.*
import org.junit.Test
import java.io.ByteArrayOutputStream

class ReleaseTest {
    private val hash = "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
    private val json = """{"code":42,"size":3,"sha256":"$hash"}"""

    @Test fun newerOnly() {
        assertEquals(885274599L, Release.parse(json.replace(":3,", ":885274599,"), 41)!!.size)
        assertNull(Release.parse(json, 42))
        assertNull(Release.parse(json, 43))
        for (invalid in listOf(json.replace("42", "0"), json.replace(":3,", ":1999999999,"),
            json.replace(hash, "bad"), json.replace(":42", ":42.1"))) {
            assertTrue(runCatching { Release.parse(invalid, 1) }.isFailure)
        }
    }

    @Test fun requireSameIdentityAndSigner() {
        val r = Release.parse(json, 41)!!
        val key = setOf("key")
        assertTrue(r.matches("wallet", "wallet", 42, key, key))
        assertFalse(r.matches("other", "wallet", 42, key, key))
        assertFalse(r.matches("wallet", "wallet", 41, key, key))
        assertFalse(r.matches("wallet", "wallet", 42, setOf("other"), key))
        assertFalse(r.matches("wallet", "wallet", 42, emptySet(), emptySet()))
    }

    @Test fun verifyEveryByteAndAllowCancellation() {
        val r = Release.parse(json, 41)!!
        val out = ByteArrayOutputStream()
        r.copyChecked("abc".byteInputStream(), out)
        assertEquals("abc", out.toString())
        for (bad in listOf("ab", "abcd", "abd")) {
            assertTrue(runCatching { r.copyChecked(bad.byteInputStream(), null) }.isFailure)
        }
        assertTrue(runCatching { r.copyChecked("abc".byteInputStream(), null) { true } }.isFailure)
    }
}
