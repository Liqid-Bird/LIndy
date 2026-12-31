package at.noah.mindy_glass;

import android.nfc.NdefMessage;
import android.nfc.NdefRecord;
import android.nfc.cardemulation.HostApduService;
import android.os.Bundle;
import com.google.mlkit.vision.barcode.common.Barcode;
import defpackage.a5;
import defpackage.kv1;
import defpackage.um0;
import defpackage.yk;
import java.util.Arrays;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyHce extends HostApduService {
    public static final byte[] X = {-46, 118, 0, 0, -123, 1, 1};
    public static final byte[] Y = {-31, 3};
    public static final byte[] Z = {-31, 4};
    public static final byte[] a0 = {0, 15, 32, 0, -16, 0, -16, 4, 6, -31, 4, 31, -2, 0, -1};
    public static final byte[] b0 = {-112, 0};
    public static final byte[] c0 = {106, -126};
    public byte[] V;
    public boolean W;

    @Override // android.nfc.cardemulation.HostApduService
    public final void onDeactivated(int i) {
        this.V = null;
        this.W = false;
    }

    @Override // android.nfc.cardemulation.HostApduService
    public final byte[] processCommandApdu(byte[] bArr, Bundle bundle) {
        byte[] bArrJ = a0;
        byte[] bArr2 = b0;
        byte[] bArr3 = c0;
        bArr.getClass();
        byte[] bArr4 = um0.a;
        byte[] bArr5 = um0.b;
        if (bArr5 != null && System.currentTimeMillis() <= um0.c && bArr.length >= 2) {
            byte b = bArr[1];
            if (b == -92) {
                int i = (bArr.length > 4 ? bArr[4] & 255 : 0) + 5;
                if (bArr.length >= i) {
                    kv1.a(i, bArr.length);
                    byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 5, i);
                    bArrCopyOfRange.getClass();
                    if (bArr[2] == 4) {
                        boolean zEquals = Arrays.equals(bArrCopyOfRange, X);
                        this.W = zEquals;
                        this.V = zEquals ? null : bArr5;
                        if (!zEquals) {
                            return a5.j(new byte[]{(byte) (bArr5.length >> 8), (byte) (bArr5.length & 255)}, bArr2);
                        }
                    } else {
                        if (this.W) {
                            if (!Arrays.equals(bArrCopyOfRange, Y)) {
                                if (Arrays.equals(bArrCopyOfRange, Z)) {
                                    byte[] byteArray = new NdefMessage(NdefRecord.createUri(new String(bArr5, yk.a)), new NdefRecord[0]).toByteArray();
                                    bArrJ = a5.j(new byte[]{(byte) (byteArray.length >> 8), (byte) byteArray.length}, byteArray);
                                }
                            }
                            this.V = bArrJ;
                            if (bArrJ != null) {
                            }
                        }
                        bArrJ = null;
                        this.V = bArrJ;
                        if (bArrJ != null) {
                        }
                    }
                    return bArr2;
                }
            } else if (b == -80) {
                if (bArr.length >= 5) {
                    int i2 = ((bArr[2] & 255) << 8) | (bArr[3] & 255);
                    int i3 = bArr[4] & 255;
                    byte[] bArr6 = this.V;
                    if (bArr6 != null && i2 < bArr6.length) {
                        int length = bArr6.length;
                        if (i3 == 0) {
                            i3 = Barcode.FORMAT_QR_CODE;
                        }
                        int iMin = Math.min(length, i3 + i2);
                        if (this.W && bArr6 != bArrJ && iMin == bArr6.length) {
                            um0.d++;
                        }
                        kv1.a(iMin, bArr6.length);
                        byte[] bArrCopyOfRange2 = Arrays.copyOfRange(bArr6, i2, iMin);
                        bArrCopyOfRange2.getClass();
                        return a5.j(bArrCopyOfRange2, bArr2);
                    }
                }
            } else if (b == -48) {
                um0.d++;
                return bArr2;
            }
        }
        return bArr3;
    }
}
