Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834676;
	b=fN4SH7EAnnkpyIcI+OtlU8PXqB/WtAomuvfG+Fl2zWmoj45JtdMGYhbpXYeniP4iL2XI
	 Qj0O78vt+fR+w1YrijO5OXKe+3/jWLp4QjydqSNzdWgyGWRVHVI+YJqd7xlbJtAhU9aMx
	 +vhAfP4d7weaxIAgRBvSkjthqTthrl7d+GSVJ0xIl9bb3Hvb2qe+cfCP+y5iRyTcfOXhJ
	 Oz6dmCSkVlISUs3MLN1ffMwknIeWrLJcG+OfjTIuQ6s1yNqD5kLug91Mfmg2v4aHM3CS3
	 qByRHufwzBs+8pG2C2C2KGcuE8TSCBJSyuOD+Y4JxFWCiW+q0qcXV9w0AoGYgAvSeRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=CC/WASuLypHsxLEjWW52gaPi2esLvpCW7imemspb6Ek=;
	b=Gi5Nd/A+PYkXmN90Xq0ys8ZxBJFJoLo85ZsyMmE7qht/6qMeL108eeHm+OdLPUC66+YH
	 NX7dD8vheWHdW3tyiIV5BnqnUo6ki+jbAV0xvSKzxxtrmH0cxENgnenWEv89BZtCi3AXb
	 Fe9p/EXTxkejDqfIdxpbD2wbKcgWBI6Lh738qwTwvZWlcw/YFRyNCixZa9jq4+jJxIwoN
	 q32aV88TLO23JUZlQWWb/A626XWIAArq2ywcPJeUZVaT26G/8HU7vA7wVdOt+4MYX5kzE
	 jnlVEwkVop+JAffXvBhQ+z0o/9ju3OVNGynhdh+5DvDVOsbhQTatIRDPZfuQiYErOaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB96F+CO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E0505606A330
	for <syzbot@lists.linux.dev>; Wed,  9 Dec 2026 16:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB96F+CO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 61E741F0092B;
	Wed,  9 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834675;
	bh=CC/WASuLypHsxLEjWW52gaPi2esLvpCW7imemspb6Ek=;
	h=From:To:Cc:Subject:Date;
	b=UB96F+COlMNnQqCiaGWHMTPsJt5YoZt8R+zYYsigCgTP/ybyIXZ2Hqx63Ro2fjYnr
	 a2MRt4xWjIdXK4QQVerSdNTuzZ0iwubZBlu+exfrrfdWeJ6cVQIUU4DCOUJd5tRXha
	 8htayhO5i/gnI/m65FfYAe7Z0wtuuBsubGoowjlLfFJnSin3k8TPCJRsQwyxe9V7eF
	 uI6YH3pTcx1T61n0cKY7Aen8hAZJJVqVhjeS3wkj2QqaZ4Uw1tjbChF/+6rg0oBUZY
	 ALgtPaLpAP3JGGGllebjYAh0kleL9fFyS+2ZLzpIcHJ8JX9c1qrhTlEQGN1xdtbz84
	 q0D6wcLyWjCyA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v7] media: az6007: Fix I2C bounds checks and mutex reinitialization
Message-ID: <85d8a174-8f4f-4ed1-9907-8f45a0435719@mail.kernel.org>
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
Date: Wed,  9 Dec 2026 16:44:35 +0000 (UTC)

In az6007_i2c_xfer(), missing length and return-value checks when accessing
st->data (an unsigned char[4096] buffer) can trigger UBSAN:
array-index-out-of-bounds when accessing st->data[j + 5] with index 4096.
In the combined write-read and read-only paths, length (which includes 6
header bytes) is not checked against sizeof(st->data), a zero-length read
in the write-read path is not rejected, and __az6007_read() is either
unchecked or only checked for ret >= len instead of ret >= 5 + len. In the
write-only path, length is also not checked against 64 bytes before copying
into st->data.

Fix az6007_i2c_xfer() by returning -EIO when msgs[i + 1].len < 1 in the
write-read path, returning -EOPNOTSUPP when length > sizeof(st->data) in
both read paths or when length > 64 in the write path, and requiring ret >=
5 + len after __az6007_read() before copying from st->data[j + 5]
(returning -EIO otherwise).

A DEBUG_LOCKS_WARN_ON() warning can occur in the mutex lock acquisition
path (__mutex_lock() / __mutex_lock_common() / __mutex_remove_waiter()) due
to corruption of the mutex wait list. A historical trace captured
mutex_init() resetting this mutex's live waiter list before the list_del
warning in the lock path: mutex_init(&state->mutex) was called inside
az6007_power_ctrl() whenever !state->warm. If the initial power-on command
fails, state->warm remains false, leaving state->mutex subject to
reinitialization on subsequent invocations of az6007_power_ctrl() while the
device is active. If another thread holds state->mutex during
az6007_i2c_xfer() and one or more I2C threads are queued on its wait list,
a concurrent az6007_power_ctrl() call executes mutex_init(&state->mutex),
replacing the live I2C waiter list with an empty list and clearing the lock
owner. When a queued waiter subsequently tries to remove itself in
__mutex_remove_waiter() on the __mutex_lock() / __mutex_lock_common() path,
its list pointers no longer match the reinitialized mutex wait list,
triggering the wait-list corruption warning in the mutex lock path.

Fix this by removing mutex_init(&state->mutex) from az6007_power_ctrl() and
moving it into a newly introduced probe callback (az6007_probe) wired to
az6007_props and az6007_cablestar_hdci_props so state->mutex is initialized
once upon device probing.

Fixes: a2c35d346d9e ("[media] az6007: Protect read/write calls with a mutex")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+0192952caa411a3be209@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0192952caa411a3be209
Link: https://syzkaller.appspot.com/ai_job?id=c7dd333f-0ce3-40f6-85d5-930b7454b3a4
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
Cc: <linux-kernel@vger.kernel.org>

---
v7:
- Dropped the change moving the blen > 64 check before debug output in
__az6007_write().

v6:
- Removed error-log rate-limiting infrastructure and dev_* logging
conversions, leaving az6007_probe() to only initialize state->mutex.
- Narrowed the commit subject and description to focus solely on the mutex
lifetime fix and noted the historical trace of mutex_init() resetting the
live waiter list before the list_del warning.
https://lore.kernel.org/all/2fd6f04f-1ab5-420b-9e52-2112330e14d8@mail.kernel.org/T/

v5:
- Extended per-error rate-limiting to __az6007_read() and __az6007_write() using dev_warn()/dev_err(), passing struct dvb_usb_device * instead of struct usb_device *.
- Generalized the rate-limiter into struct az6007_err_rl (16 slots with explicit used tracking and fallback state) protected by state->err_rl_lock, initialized in az6007_probe().
- Updated commit description to place the mutex wait-list corruption in the lock acquisition path and note when suppressed error counts are printed.
https://lore.kernel.org/all/64766062-48c3-4eef-b90b-1f507657bea4@mail.kernel.org/T/

v4:
- Replaced pr_info_ratelimited() with per-error dev_info() ratelimiting and message suppression reporting in az6007_i2c_xfer().
- Initialized per-error ratelimit structures in az6007_probe().
- Updated description to state that the crash report does not identify the specific store that damaged the mutex wait list.
- Kept the mutex wait-list corruption warning clearly separate from the oversized-read UBSAN report, noting the failed-power mutex reset as a separate targeted observation.
https://lore.kernel.org/all/3358bfbf-b3f2-4d79-ba21-7f6cc50adb62@mail.kernel.org/T/

v3:
- Use pr_info_ratelimited() instead of pr_info() for transfer error logging in az6007_i2c_xfer().
- Reorder the commit description to lead with the mutex wait-list corruption warning and keep the oversized buffer access issue distinct.
- Describe the failed-power reset with a queued I2C waiter as observed on the base commit.
- Clarify in the description that short USB replies now return -EIO and writes over 64 bytes fail before copying into the bounce buffer.
https://lore.kernel.org/all/391e1e11-54c8-4c10-ad15-7ea3659ec388@mail.kernel.org/T/

v2:
- Require ret >= 5 + len instead of ret >= len in read paths before copying from st->data.
- Limit write transfers to 64 bytes instead of sizeof(st->data).
- Clarify in commit description that the crash report indicates mutex wait list corruption, distinct from the out-of-bounds read buffer issue, and that the failed-power mutex reset was observed on the base commit.
https://lore.kernel.org/all/baa09ccd-e29d-4434-bfd6-cebf6a9b8413@mail.kernel.org/T/

v1:
https://lore.kernel.org/all/98467e25-6e27-41d8-94d9-5367714ce9b0@mail.kernel.org/T/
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
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
