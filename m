Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866379;
	b=jGC5yhIC1V+E9ZLvL2J1W02HoSmS5X/HkCJ7RUtkEcd6GhQnx13bAndiPFomjnh41epF
	 HUgfeLk8BGPcMYXzO+gEsTNGRFjI5kTmIoGHvuTHXz87L1q+vJKE2FZwKHYIPOwIG+sV7
	 pDo/RGuTsgkoCI4+TsunVtpqOM9YEYb3wI7YoywsdxlWGcUWC2qSobhrbuPayrhmr8OBC
	 hWMdiVznsxyriUEC4TyyZ6o9raiuV5ofp4MTsVyUa0hWsZ1sMsX7J2CsqQtyUVaFCGikm
	 qVDIKjKVYV0Z2wfPwe1rgmHwKZJFKVK7v8vJ8SYtJetpmxQTfaEV2aVkdRbfp3PXuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=G3YjcZlwh5lMntg57HVzGRlVwu0tfw2YeZGk80Q1RBo=;
	b=BiN0+7f2fmB1fzwPvxlwyh5scwL7ym2T7KFs7/drxj+eM8w3xNor4gEdFAK2AExgRifj
	 1X0Y1oHjJXg1/430r/oIqhnDekx04oAPLZif3nRuNcuYd8D1HoH5Dhh2y/D5n1sv+0jC3
	 00pEz3GIIYoQELdDXUdMWBOM3FkWGk4tE0/eKZVeSmN0arNVzv8vSeVI7L8SQCC+aflrW
	 RvByv/IhevQmOstZIti1X8pMQCW7ldALcxW+xjApKl+bIAyHsovL9tNOYIDp3b+7PYJgF
	 bRtNHAxNUdABGBbMaNw/82tWl6ZZeFLCEluHLdS0dfCCBLKiEumm3P/KJdVr3KOiRxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pp48b95A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 86EFC606A31A;
	Mon, 21 Dec 2026 15:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pp48b95A
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C1CA31F000D9;
	Mon, 21 Dec 2026 15:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866379;
	bh=G3YjcZlwh5lMntg57HVzGRlVwu0tfw2YeZGk80Q1RBo=;
	h=From:To:Cc:Subject:Date;
	b=Pp48b95A5bsUhFzK9qI4LOptw1m3EJc2RTJCVBIvkmi+zJPmlAy1L31YAfh70BJmV
	 CjrmwcqUtHzslc7tZHAC4lNd9MnyTRM61zjBnt4s1QY06VGqexUGWLMasjkU3hftnb
	 8o07/NdIsT7OGXvyS4YNBh1ZXc/U/RN8pBAzncA9KRxDwLMv6DNCJMYp4I4mBTrxBO
	 QVgOWVhI5lQokg2+sXuJyOzUliMcYf8DlGpR0lsGDK1CJDNMZGMO2vBbbCRC8xkeJc
	 Ms+ezgoGVwzqNYl5GvfEDmADhax9kIHRkATGYO/lTFnu3f2wLsB4TTUkkhDFI3hMx5
	 1hx2vrYcLc1Jw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Bart Chronowski <immersa.bartosz.chronowski@gmail.com>, <linux-media@vger.kernel.org>, "Mauro Carvalho Chehab" <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, syzbot@lists.linux.dev
Subject: [PATCH] media: az6007: Fix mutex lifetime and validate I2C transfers
Message-ID: <4a48a439-1b2a-4d2f-83de-5a36a280c100@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 21 Dec 2026 15:19:38 +0000 (UTC)

From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>

In az6007_power_ctrl(), mutex_init(&state->mutex) is called whenever
!state->warm. If an earlier power-on attempt fails before state->warm is
set, retryable power control can re-enter this path while the device is
active and reinitialize state->mutex, corrupting a live mutex wait list
when concurrent callers such as az6007_i2c_xfer() are queued on it and
triggering a DEBUG_LOCKS_WARN_ON() warning in the mutex lock path.

In addition, az6007_i2c_xfer() does not validate transfer lengths against
st->data or verify that __az6007_read() returns enough bytes for the 5-byte
response header and payload. Large transfers can index past the 4096-byte
st->data buffer, triggering a UBSAN array-index-out-of-bounds error when
reading st->data[j + 5], and short or zero-length reads can copy
uninitialized data.

Remove mutex_init(&state->mutex) from az6007_power_ctrl() and initialize it
once at probe time in a new az6007_probe() callback wired to az6007_props
and az6007_cablestar_hdci_props. In az6007_i2c_xfer(), reject joined reads
with msgs[i + 1].len < 1 with -EIO, reject joined-read and single-read
transfers exceeding sizeof(st->data) and writes with payload length
exceeding 64 bytes with -EOPNOTSUPP, and check that __az6007_read() returns
at least 5 + len bytes in both read paths before reading from st->data,
returning -EIO otherwise.

Fixes: a2c35d346d9e ("[media] az6007: Protect read/write calls with a mutex")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+0192952caa411a3be209@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0192952caa411a3be209
Link: https://syzkaller.appspot.com/ai_job?id=a1fd807e-bdab-4da0-8a2e-d0e57d480b0a
Signed-off-by: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>

---
diff --git a/drivers/media/usb/dvb-usb-v2/az6007.c b/drivers/media/usb/dvb-usb-v2/az6007.c
index 65ef045b7..9e1101830 100644
--- a/drivers/media/usb/dvb-usb-v2/az6007.c
+++ b/drivers/media/usb/dvb-usb-v2/az6007.c
@@ -694,8 +694,6 @@ static int az6007_power_ctrl(struct dvb_usb_device *d, int onoff)
 	pr_debug("%s()\n", __func__);
 
 	if (!state->warm) {
-		mutex_init(&state->mutex);
-
 		ret = az6007_write(d, AZ6007_POWER, 0, 2, NULL, 0);
 		if (ret < 0)
 			return ret;
@@ -770,14 +768,22 @@ static int az6007_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[],
 			if (az6007_xfer_debug)
 				printk(KERN_DEBUG "az6007: I2C W/R addr=0x%x len=%d/%d\n",
 				       addr, msgs[i].len, msgs[i + 1].len);
+			if (msgs[i + 1].len < 1) {
+				ret = -EIO;
+				goto err;
+			}
 			req = AZ6007_I2C_RD;
 			index = msgs[i].buf[0];
 			value = addr | (1 << 8);
 			length = 6 + msgs[i + 1].len;
 			len = msgs[i + 1].len;
+			if (length > sizeof(st->data)) {
+				ret = -EOPNOTSUPP;
+				goto err;
+			}
 			ret = __az6007_read(d->udev, req, value, index,
 					    st->data, length);
-			if (ret >= len) {
+			if (ret >= 5 + len) {
 				for (j = 0; j < len; j++)
 					msgs[i + 1].buf[j] = st->data[j + 5];
 			} else
@@ -797,6 +803,10 @@ static int az6007_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[],
 			value = addr | (1 << 8);
 			length = msgs[i].len - 1;
 			len = msgs[i].len - 1;
+			if (length > 64) {
+				ret = -EOPNOTSUPP;
+				goto err;
+			}
 			for (j = 0; j < len; j++)
 				st->data[j] = msgs[i].buf[j + 1];
 			ret =  __az6007_write(d->udev, req, value, index,
@@ -815,10 +825,18 @@ static int az6007_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[],
 			value = addr;
 			length = msgs[i].len + 6;
 			len = msgs[i].len;
+			if (length > sizeof(st->data)) {
+				ret = -EOPNOTSUPP;
+				goto err;
+			}
 			ret = __az6007_read(d->udev, req, value, index,
 					    st->data, length);
-			for (j = 0; j < len; j++)
-				msgs[i].buf[j] = st->data[j + 5];
+			if (ret >= 5 + len) {
+				for (j = 0; j < len; j++)
+					msgs[i].buf[j] = st->data[j + 5];
+			} else {
+				ret = -EIO;
+			}
 		}
 		if (ret < 0)
 			goto err;
@@ -889,6 +907,15 @@ static int az6007_download_firmware(struct dvb_usb_device *d,
 	return cypress_load_firmware(d->udev, fw, CYPRESS_FX2);
 }
 
+static int az6007_probe(struct dvb_usb_device *d)
+{
+	struct az6007_device_state *state = d_to_priv(d);
+
+	mutex_init(&state->mutex);
+
+	return 0;
+}
+
 /* DVB USB Driver stuff */
 static struct dvb_usb_device_properties az6007_props = {
 	.driver_name         = KBUILD_MODNAME,
@@ -897,6 +924,7 @@ static struct dvb_usb_device_properties az6007_props = {
 
 	.adapter_nr          = adapter_nr,
 	.size_of_priv        = sizeof(struct az6007_device_state),
+	.probe               = az6007_probe,
 	.i2c_algo            = &az6007_i2c_algo,
 	.tuner_attach        = az6007_tuner_attach,
 	.frontend_attach     = az6007_frontend_attach,
@@ -919,6 +947,7 @@ static struct dvb_usb_device_properties az6007_cablestar_hdci_props = {
 
 	.adapter_nr          = adapter_nr,
 	.size_of_priv        = sizeof(struct az6007_device_state),
+	.probe               = az6007_probe,
 	.i2c_algo            = &az6007_i2c_algo,
 	.tuner_attach        = az6007_tuner_attach,
 	.frontend_attach     = az6007_cablestar_hdci_frontend_attach,


base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
