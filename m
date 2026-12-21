Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865178;
	b=2YTIwGgbVh8FE164jF0nJd7FfKjoqfM5kb5pbw5+72JWsChog03w+z+Yamcj999Z0lsa
	 tgS1YSIkI3D4c9g3FNR9o9JcxVsya1vgpQcvW1rT0xGMKB86Tcx/ZxfRFXVkJoAHgFHmb
	 U50SBD6BTDwFjsWd8kIvM0fFphIOaI2A/uENtjwWX/AZ93svjJbaiXfZn0BHimk16DBmy
	 575vqiUapQyofZVYnETjM5AjW68cVGeAXc+xILlJ6+fpZI7RLtjaoPfqaGOU7K1salnzu
	 JroQIkB2OB1nIVWoR21VV00taArCSN2xmKqFhBDifwy7oN8QbIPhddKS/Ihytl2ZEQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Zo4y+WeTWoByvqQPeJmJc57GKtXcrJHND7UHGG8hbOU=;
	b=qTrm7/ieo3lUpLU2/LUnaViyCefvwwKfUh0KV7fYcCDb7oit6W8GRx+9xCPuJY6Y6QJ5
	 25Lj0+nm1NUH0DkhGkr6poe1deEQG2pdxeOtoR0dhn0TvjOjbB6bZI3/hVMF9VJ0ACUv1
	 QWYHOdzQDbvs38MYUdedLoJSfpiYRXK3n50U17kAg3dXp1Yf2gcat7YWChLzDl79GudXr
	 s5HdsrZcgb6cK+a8Cae279HuMY4BM+MTSLQvYMcfDbmwKBhqGHH/byG/sgpH5Rl8BcYj4
	 zQJznp0hCCA2oum5fheclwBxemcNBAWFPr0rP8G6TZ0uWN8es3FmcSeleaxna8fJKjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZnknHHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BAAFE606A333
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 14:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZnknHHx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 79C151F000D9;
	Mon, 21 Dec 2026 14:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865178;
	bh=Zo4y+WeTWoByvqQPeJmJc57GKtXcrJHND7UHGG8hbOU=;
	h=From:To:Cc:Subject:Date;
	b=NZnknHHxtphFGT7PBFcLShjnp3KvRAIGFVMcPYzW1S07Z/mV34ALHMw1wWuQa6cKN
	 8/0oZzE0pObf4PiGGCB0eQtEfDOLDznymNTzWzFEoCYTRdCQmITzeAXOX+Bhfxss/2
	 CH524V8I1C9MkC/X3hJVkLbExH7HZuatzCZgp8w+y7dY0ySswNNTiBVFVCePp05obb
	 SU+nwWaVrZplBiC9o7BO+4zNnzrM4pqby8ewHx6fDo99TtZ1C53fNhfrxgosLMSZIJ
	 HTdVZyaAI9/x11kaTvAU8BgGQB4L6+yzoYhS+Y/B7zBki1MHv7PCPVp2jdiyK6fjyd
	 RHr5N57ugBdNA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v13] media: az6007: Fix mutex lifetime and validate I2C transfers
Message-ID: <3a6275e2-4bae-44c4-9330-698ab48dd663@mail.kernel.org>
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
Date: Mon, 21 Dec 2026 14:59:38 +0000 (UTC)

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
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
Cc: <linux-kernel@vger.kernel.org>
Cc: <stable@vger.kernel.org>

---
v13:
- No changes from the previous version

v12:
- Updated commit subject and description to cover both the mutex
initialization fix and the joined-read, write, and single-read length and
short-reply checks in az6007_i2c_xfer() (no code changes).
- Removed the non-standard Assisted-by trailer.
https://lore.kernel.org/all/78c562b9-80ef-413b-bbcd-2ecc39f739c7@mail.kernel.org/T/

v11:
- Updated commit subject and description to cover only the mutex
initialization fix (the az6007_i2c_xfer() changes from v1 remain in the
diff)
https://lore.kernel.org/all/1d0992ee-e940-4cbb-a3af-5a42194b915b@mail.kernel.org/T/

v10:
- Updated the commit summary and description to match the full diff,
covering the az6007_i2c_xfer() length and short-read checks in addition to
the state->mutex initialization fix.
- No code changes from the previous version (the az6007_i2c_xfer() hunks
remain in the patch).
https://lore.kernel.org/all/78c750f1-5e5a-493b-a63e-b2f0ffeff7b5@mail.kernel.org/T/

v9:
- Shortened commit message to focus on the mutex lifetime fix and clarify
how retryable power control can reinitialize a live mutex wait list.
https://lore.kernel.org/all/183a658c-97c2-47a5-bda2-1bd2595afe47@mail.kernel.org/T/

v8:
- Updated commit subject and description to focus solely on the mutex
lifetime defect and probe-time initialization fix, removing discussion of
az6007_i2c_xfer() bounds, length, and short-reply checks.
https://lore.kernel.org/all/02a99e69-24f2-4c43-9c2a-7f6b04fda5d6@mail.kernel.org/T/

v7:
- Dropped the change moving the blen > 64 check before debug output in
__az6007_write().
https://lore.kernel.org/all/85d8a174-8f4f-4ed1-9907-8f45a0435719@mail.kernel.org/T/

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
