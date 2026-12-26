Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312754;
	b=vTpoP7TolcYCTnp/rOOjOpmqv6MmQSg9oUCfF7zUpmg4jbgU7R/8wkHE/u72jHdcFfHz
	 UFdmcQch3O+FK/+LdDpjKxgA6gXqAZINxB2cNQF97geMYkabR8Ohrxlyu7z2uEwrDq/j8
	 2BRCa68CiNOuM8dZeMSBWnwHNmfAwxyj+5gkORNqJ60aP25UIqf50GfudWUMM/u2PFO1h
	 a7as0dnxlIpIC0etkZBdfw5GR84JJjnypXE8SWTjYQIHY9volZyop9mUWtXDaS9BpPPJu
	 Pz8HV0mx6039uj1bBNErWi9n+GngnWpcAjs5HwfFWTpngayHlb1aNqJbtBZf+CIgNHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=beBXekDqXSMikjK//qPZUOyHvIeKx47podXyGtIfep4=;
	b=C5w/fadpcEsZwWW3TtMvoqAM2OcnM6BBfLeZpK6v387xu49gCEEYPVe78L4GGbWafxVt
	 vPSuh1/gdFwUj+KAgpuZkznhhn9Xbsqe4gGKRkZmJofqO2XTiWTC7+invlq1i4TCpKrVC
	 kYbsihSv1M23EfBsgfbfry0qftH2D19/UR/fLdp49jG7qNqFLJABaP7XILjAcPncRvKvj
	 yZjf/McMuO72a+ZQNNaTVubAIVWESi5oea+lnJlSBBdykBm1M3mFKXOWX7arXIV6lp4PV
	 GIUR59+lL8lgRqs4v39qCGKfpEuTabSMVOIMRFDdO2Ipp9Mcnl7RyWeFUZtG25V+9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GU5K23+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DC3FD606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 19:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GU5K23+q
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 829B91F000DA;
	Sat, 26 Dec 2026 19:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798312754;
	bh=beBXekDqXSMikjK//qPZUOyHvIeKx47podXyGtIfep4=;
	h=From:To:Cc:Subject:Date;
	b=GU5K23+qacFD7v4zF62XPYiOExgQ1+8M0BrtLX/Z5UvzCCVoRGvkl5dJ8vhqz0GTr
	 hHeF3i15NUKeBbb3e7H4u+FAB1y8SbUkm2PsF+7ld4gE5rlqYrkCBVNNDiXBg2osp1
	 aAA7GKzuGVhLJnOXSd8kC4rox+xkH63oEbyQfgL1qorksLxhYzbblI6kc8brEI0q3E
	 U3jRILz0VfrCARjLfIQETo8Y3vJBA1YFQB+UUj0BohnM283eAD1nnr411W+VduXRfK
	 pLMvc6kyMgBmVkDpxMHEe/JU3j/DzHxj8f84DugLMzbeEej++qKSu1Rsq9R6zy7nir
	 K2a5185ZyBaLw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] i2c: cp2615: validate USB bulk IN response lengths
Message-ID: <8636d404-becb-4064-802c-c2c8b2f43344@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 19:19:14 +0000 (UTC)

cp2615_i2c_recv() passes NULL for the actual_length parameter of
usb_bulk_msg() and does not validate either the received USB transfer
length or the device-reported i2c_r->read_len before copying data into
msg->buf. Because the message buffer is zero-allocated with kzalloc_obj(),
a truncated response leaves missing header or payload bytes zeroed. When a
device reports CP2615_SUCCESS with fewer bytes than requested,
cp2615_i2c_recv() returns 0 without filling all msg->len bytes and
cp2615_i2c_xfer() reports success. In i2c_smbus_xfer_emulated(), the stack
buffer msgbuf1 only initializes msgbuf1[0], so a short I2C_SMBUS_WORD_DATA
or I2C_SMBUS_PROC_CALL read leaves msgbuf1[1] uninitialized, which is
stored into data->word and copied to userspace by i2cdev_ioctl_smbus(),
triggering a KMSAN kernel-infoleak. Conversely, an oversized
i2c_r->read_len can overflow msg->buf (including write-only message
buffers) and read past struct cp2615_iop_msg. Similarly, cp2615_check_iop()
ignores the received length from usb_bulk_msg() before inspecting msg->msg
and info->part_id.

Pass the expected read length (i2c_w.read_len) into cp2615_i2c_recv() and
capture actual_len from usb_bulk_msg(). Return -EIO if actual_len is
smaller than the IOP and I2C transfer result headers before reading
msg->msg, i2c_r->tag, or i2c_r->status. Check
cp2615_check_status(i2c_r->status) first so device error codes still
propagate unchanged, then verify that i2c_r->read_len matches the expected
length and that actual_len covers both the headers and the expected
payload, returning -EIO on any mismatch. Only call memcpy() when the
expected length is non-zero, copying the validated expected length rather
than the untrusted i2c_r->read_len, and consolidate kfree(msg) cleanup
under a single out label. In cp2615_check_iop(), capture actual_len from
usb_bulk_msg() and return -EIO if it is smaller than the IOP header plus
struct cp2615_iop_accessory_info before inspecting msg->msg and
info->part_id.

Checking actual_len < hdr_len + len rather than exact equality still
accepts bulk IN packets that carry trailing padding while rejecting
truncated responses.

Fixes: 4a7695429ead ("i2c: cp2615: add i2c driver for Silicon Labs' CP2615 Digital Audio Bridge")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+d64bae125494a928c0d3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d64bae125494a928c0d3
Link: https://syzkaller.appspot.com/ai_job?id=4a938731-b002-403a-b303-7f84eb4fed6b
To: "Andi Shyti" <andi.shyti@kernel.org>
To: =?utf-8?q?Bence_Cs=C3=B3k=C3=A1s?= <bence98@sch.bme.hu>
To: <linux-i2c@vger.kernel.org>

---
diff --git a/drivers/i2c/busses/i2c-cp2615.c b/drivers/i2c/busses/i2c-cp2615.c
index 5032198ae..f99855b7f 100644
--- a/drivers/i2c/busses/i2c-cp2615.c
+++ b/drivers/i2c/busses/i2c-cp2615.c
@@ -136,34 +136,45 @@ cp2615_i2c_send(struct usb_interface *usbif, struct cp2615_i2c_transfer *i2c_w)
 }
 
 static int
-cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf)
+cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf,
+		unsigned char len)
 {
+	const int hdr_len = offsetof(struct cp2615_iop_msg, data) +
+			    offsetof(struct cp2615_i2c_transfer_result, data);
 	struct usb_device *usbdev = interface_to_usbdev(usbif);
 	struct cp2615_iop_msg *msg;
 	struct cp2615_i2c_transfer_result *i2c_r;
-	int res;
+	int actual_len, res;
 
 	msg = kzalloc_obj(*msg);
 	if (!msg)
 		return -ENOMEM;
 
 	res = usb_bulk_msg(usbdev, usb_rcvbulkpipe(usbdev, IOP_EP_IN), msg,
-			   sizeof(struct cp2615_iop_msg), NULL, 0);
-	if (res < 0) {
-		kfree(msg);
-		return res;
-	}
+			   sizeof(struct cp2615_iop_msg), &actual_len, 0);
+	if (res < 0)
+		goto out;
 
 	i2c_r = (struct cp2615_i2c_transfer_result *)&msg->data;
-	if (msg->msg != htons(iop_I2cTransferResult) || i2c_r->tag != tag) {
-		kfree(msg);
-		return -EIO;
+	if (actual_len < hdr_len ||
+	    msg->msg != htons(iop_I2cTransferResult) || i2c_r->tag != tag) {
+		res = -EIO;
+		goto out;
 	}
 
 	res = cp2615_check_status(i2c_r->status);
-	if (!res)
-		memcpy(buf, &i2c_r->data, i2c_r->read_len);
+	if (res)
+		goto out;
 
+	if (i2c_r->read_len != len || actual_len < hdr_len + len) {
+		res = -EIO;
+		goto out;
+	}
+
+	if (len)
+		memcpy(buf, &i2c_r->data, len);
+
+out:
 	kfree(msg);
 	return res;
 }
@@ -171,9 +182,12 @@ cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf)
 /* Checks if the IOP is functional by querying the part's ID */
 static int cp2615_check_iop(struct usb_interface *usbif)
 {
+	const int min_len = offsetof(struct cp2615_iop_msg, data) +
+			    sizeof(struct cp2615_iop_accessory_info);
 	struct cp2615_iop_msg *msg = kzalloc_obj(*msg);
 	struct cp2615_iop_accessory_info *info = (struct cp2615_iop_accessory_info *)&msg->data;
 	struct usb_device *usbdev = interface_to_usbdev(usbif);
+	int actual_len;
 	int res = cp2615_init_iop_msg(msg, iop_GetAccessoryInfo, NULL, 0);
 
 	if (res)
@@ -185,11 +199,11 @@ static int cp2615_check_iop(struct usb_interface *usbif)
 		goto out;
 
 	res = usb_bulk_msg(usbdev, usb_rcvbulkpipe(usbdev, IOP_EP_IN),
-			       msg, sizeof(struct cp2615_iop_msg), NULL, 0);
+			       msg, sizeof(struct cp2615_iop_msg), &actual_len, 0);
 	if (res)
 		goto out;
 
-	if (msg->msg != htons(iop_AccessoryInfo)) {
+	if (actual_len < min_len || msg->msg != htons(iop_AccessoryInfo)) {
 		res = -EIO;
 		goto out;
 	}
@@ -236,7 +250,7 @@ cp2615_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 		ret = cp2615_i2c_send(usbif, &i2c_w);
 		if (ret)
 			break;
-		ret = cp2615_i2c_recv(usbif, i2c_w.tag, msg->buf);
+		ret = cp2615_i2c_recv(usbif, i2c_w.tag, msg->buf, i2c_w.read_len);
 	}
 	if (ret < 0)
 		return ret;


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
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
