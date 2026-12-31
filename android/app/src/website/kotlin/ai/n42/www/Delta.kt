package ai.n42.www

import java.io.DataInputStream
import java.io.File
import java.io.InputStream
import java.io.OutputStream
import java.io.RandomAccessFile
import java.util.zip.GZIPInputStream

// N42D1 records contain a base offset (-1 for literal data) and a positive byte count.
internal fun rebuild(base: File, patch: InputStream, output: OutputStream, size: Long, cancelled: () -> Boolean) {
  RandomAccessFile(base, "r").use { source ->
    DataInputStream(GZIPInputStream(patch, 65536)).use { input ->
      val magic = ByteArray(5)
      input.readFully(magic)
      require(magic.contentEquals("N42D1".toByteArray()))
      var remaining = size
      var records = 0
      val buffer = ByteArray(65536)
      while (remaining > 0) {
        require(++records <= 16384)
        val offset = input.readInt()
        var length = input.readInt()
        require(offset >= -1 && length > 0 && length <= remaining)
        if (offset >= 0) {
          require(offset.toLong() + length <= source.length())
          source.seek(offset.toLong())
        }
        remaining -= length
        while (length > 0) {
          check(!cancelled())
          val count = minOf(buffer.size, length)
          if (offset == -1) input.readFully(buffer, 0, count)
          else source.readFully(buffer, 0, count)
          output.write(buffer, 0, count)
          length -= count
        }
      }
      require(input.read() == -1)
    }
  }
}
