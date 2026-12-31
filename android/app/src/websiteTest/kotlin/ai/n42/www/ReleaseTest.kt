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

    @Test fun cohortAndMinimum() {
        val policy = json.dropLast(1) + ""","rollout":10,"minCode":40}"""
        assertNull(Release.parse(policy, 39, 10))
        assertTrue(Release.parse(policy, 39, 9)!!.required)
        assertFalse(Release.parse(policy, 40, 0)!!.required)
        assertNull(Release.parse(policy.replace(":10", ":0"), 39, 0))
        for (bad in listOf(policy.replace(":10", ":101"), policy.replace(":40", ":43"))) {
            assertTrue(runCatching { Release.parse(bad, 39) }.isFailure)
        }
        val patch = json.dropLast(1) + ""","delta":{"fromCode":41,"size":2,"sha256":"$hash"}}"""
        assertNull(Release.parse(patch, 40)!!.delta)
        assertEquals(2L, Release.parse(patch, 41)!!.delta!!.size)
    }

    @Test fun rebuildAndRejectInvalidRanges() {
        val base = java.io.File.createTempFile("old", ".apk")
        try {
            base.writeText("abcd")
            fun apply(offset: Int, length: Int): String {
                val bytes = ByteArrayOutputStream()
                java.io.DataOutputStream(java.util.zip.GZIPOutputStream(bytes)).use {
                    it.writeBytes("N42D1")
                    it.writeInt(offset)
                    it.writeInt(length)
                    it.writeInt(-1)
                    it.writeInt(1)
                    it.writeByte(33)
                }
                val out = ByteArrayOutputStream()
                rebuild(base, bytes.toByteArray().inputStream(), out, 3L) { false }
                return out.toString()
            }
            assertEquals("bc!", apply(1, 2))
            for ((off, len) in listOf(3 to 2, -2 to 2, 0 to 0, 0 to 3, 0 to 4)) {
                assertTrue(runCatching { apply(off, len) }.isFailure)
            }
        } finally {
            base.delete()
        }
    }
}
