package __PKG__

import android.app.Activity
import android.content.ComponentName
import android.content.Intent
import android.nfc.NfcAdapter
import android.nfc.cardemulation.CardEmulation
import android.nfc.cardemulation.HostApduService
import android.nfc.tech.IsoDep
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream

/**
 * NFC Handy an Handy (Android Beam gibt es nicht mehr): der Sender spielt eine Karte (HCE, [LindyHce]),
 * der Empfaenger liest sie im Reader-Modus. Inhalt = der Teilen-Link.
 * Ablauf: SELECT (unsere AID) -> Laenge, READ (B0, Offset) in Stuecken, D0 = fertig (Sender zeigt Haken).
 */
object LindyNfc {
    // F0 + "LINDY1": eigene AID, dieselbe steht in res/xml/lindy_hce.xml
    private val AID = byteArrayOf(0xF0.toByte(), 0x4C, 0x49, 0x4E, 0x44, 0x59, 0x31)
    @Volatile var payload: ByteArray? = null
    @Volatile var until = 0L
    @Volatile var sent = 0
    private var pending: MethodChannel.Result? = null
    private val main = Handler(Looper.getMainLooper())

    /** 0 = kein NFC, 1 = aus, 2 = an */
    fun state(a: Activity): Int {
        val n = NfcAdapter.getDefaultAdapter(a) ?: return 0
        return if (n.isEnabled) 2 else 1
    }

    fun settings(a: Activity) = a.startActivity(Intent(Settings.ACTION_NFC_SETTINGS))

    fun send(a: Activity, text: String) {
        payload = text.toByteArray(Charsets.UTF_8)
        until = System.currentTimeMillis() + 180_000 // nie dauerhaft als Karte offen
        try {
            val n = NfcAdapter.getDefaultAdapter(a) ?: return
            CardEmulation.getInstance(n).setPreferredService(a, ComponentName(a, LindyHce::class.java))
        } catch (_: Exception) {}
    }

    fun stopSend(a: Activity) {
        payload = null
        try {
            val n = NfcAdapter.getDefaultAdapter(a) ?: return
            CardEmulation.getInstance(n).unsetPreferredService(a)
        } catch (_: Exception) {}
    }

    /** Wartet auf das andere Handy; Ergebnis = Link oder null (abgebrochen). */
    fun receive(a: Activity, result: MethodChannel.Result) {
        val n = NfcAdapter.getDefaultAdapter(a) ?: return result.success(null)
        finish(null)
        pending = result
        val flags = NfcAdapter.FLAG_READER_NFC_A or NfcAdapter.FLAG_READER_NFC_B or
            NfcAdapter.FLAG_READER_SKIP_NDEF_CHECK or NfcAdapter.FLAG_READER_NO_PLATFORM_SOUNDS
        val opts = Bundle().apply { putInt(NfcAdapter.EXTRA_READER_PRESENCE_CHECK_DELAY, 250) }
        n.enableReaderMode(a, { tag ->
            val text = try { read(IsoDep.get(tag)) } catch (_: Exception) { null }
            // fremde Karte oder abgerissen: weiter warten
            if (text != null) main.post {
                try { n.disableReaderMode(a) } catch (_: Exception) {}
                finish(text)
            }
        }, flags, opts)
    }

    fun stopReceive(a: Activity) {
        try { NfcAdapter.getDefaultAdapter(a)?.disableReaderMode(a) } catch (_: Exception) {}
        finish(null)
    }

    private fun finish(v: String?) {
        val p = pending
        pending = null
        p?.success(v)
    }

    private fun read(iso: IsoDep?): String? {
        if (iso == null) return null
        iso.connect()
        iso.timeout = 2000
        try {
            val r = iso.transceive(byteArrayOf(0x00, 0xA4.toByte(), 0x04, 0x00, AID.size.toByte()) + AID + byteArrayOf(0x00))
            if (!ok(r) || r.size < 4) return null
            val len = ((r[0].toInt() and 0xFF) shl 8) or (r[1].toInt() and 0xFF)
            if (len <= 0 || len > 8000) return null
            val out = ByteArrayOutputStream()
            while (out.size() < len) {
                val off = out.size()
                val n = minOf(200, len - off)
                val c = iso.transceive(byteArrayOf(0x00, 0xB0.toByte(), (off shr 8).toByte(), (off and 0xFF).toByte(), n.toByte()))
                if (!ok(c) || c.size < 3) return null
                out.write(c, 0, c.size - 2)
            }
            try { iso.transceive(byteArrayOf(0x00, 0xD0.toByte(), 0x00, 0x00, 0x00)) } catch (_: Exception) {}
            return String(out.toByteArray(), Charsets.UTF_8)
        } finally {
            try { iso.close() } catch (_: Exception) {}
        }
    }

    private fun ok(r: ByteArray) = r.size >= 2 && r[r.size - 2] == 0x90.toByte() && r[r.size - 1] == 0x00.toByte()
}

/** Die "Karte": antwortet nur, solange im Teilen-Fenster "Per NFC" offen ist. */
class LindyHce : HostApduService() {
    override fun processCommandApdu(apdu: ByteArray, extras: Bundle?): ByteArray {
        val p = LindyNfc.payload
        if (p == null || System.currentTimeMillis() > LindyNfc.until || apdu.size < 2) return NO
        return when (apdu[1]) {
            0xA4.toByte() -> byteArrayOf((p.size shr 8).toByte(), (p.size and 0xFF).toByte()) + OK
            0xB0.toByte() -> {
                if (apdu.size < 5) return NO
                val off = ((apdu[2].toInt() and 0xFF) shl 8) or (apdu[3].toInt() and 0xFF)
                val n = apdu[4].toInt() and 0xFF
                if (off >= p.size) NO else p.copyOfRange(off, minOf(p.size, off + n)) + OK
            }
            0xD0.toByte() -> {
                LindyNfc.sent++
                OK
            }
            else -> NO
        }
    }

    override fun onDeactivated(reason: Int) {}

    companion object {
        private val OK = byteArrayOf(0x90.toByte(), 0x00)
        private val NO = byteArrayOf(0x6A, 0x82.toByte())
    }
}
