Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918634;
	b=Nlv1vMj1nenYas/hcqQ37Bxk7tpwkuUErmaYYyNCvWKhtf5VAccMfXvqRG8PX/qaPJ7K
	 /k307EtqZ2HX29JPZtMTqOyH0tuRUngNG4imM3jaFMuhyryXoTTNH9Mpkhw+V7zfmyaf7
	 etRZ8zgy6CBR/VSy0akg2gWzfuUJ67BXd991lisVHMKjrdNXLdHHXy6CWd0dGv0U+o+xj
	 tP6DHDQVdKFXoshH1uAfF/sDQyOR+1QOUHUS/oqW5tfnzFa3iFsEPNcR4zbh91b2k7ymO
	 eNAcK7mX1/G7hdVJZrBLoEeCQO+XDk4tblWZGT/lFYBUo5Gi5ylneIjekSQsEZXBkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=kf3VqLT5scHOveIis7ZPvczn5jWGkvIbvNKM35IToLE=;
	b=17K/nUcunyEfaZahy+LEyQn0VstUfWMbITi1p0k53jg0unV+WumqfWMdCuQKABaCl3m+
	 GVVVd4rVe3l8RnSjZx/xTpwTka0wAChU3uLPP8BaSeMNjQhTqAz4zkL3Mg4UFQ6S6NOja
	 3D7KukKeJCC9VSxbPJ9BAzBGf0kzbLVFXCMK4iPYU/HAesKUhi3310NTFRmGM5oJtdjq9
	 N8me5xMEx72hy8XMxeQu6Fe8wP3zaWrxOtVxdqK4V7TB1laC1vYnJ7tM61vPUyeVZktgP
	 6jANDRp5PzPmzyCQdedzVCRyk57n40qhu5stoOE/910epO79d6CMf59KG/+RCgIzjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaHr2sSs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 07ABC606A323
	for <syzbot@lists.linux.dev>; Sun, 29 Nov 2026 02:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaHr2sSs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C2A2F1F000C1;
	Sun, 29 Nov 2026 02:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918633;
	bh=kf3VqLT5scHOveIis7ZPvczn5jWGkvIbvNKM35IToLE=;
	h=From:To:Cc:Subject:Date;
	b=LaHr2sSs/0/3u1cxcNUCS/crgMdm4sx2nt2ZGEM2kEc3IVbulIhrCekm4wgGaP0y5
	 CTE3ReHe/ivdfCPu3nf05flI4KmFxgIlpN7DI9qKgY9B9GwTvYL3Ecrdtcvvftc6lz
	 3k5hmaSPJVJBgUaR/AyWfgs4x39B+cWFOSkHe8N2KG9hXnBdpB8uwEbkBPOxQSmvaJ
	 ZdtiUzJjFIC1ManiwVwuXF106Sd1wt2p0UMYppqRMmJaxulm6arjuCZPxX+IZX0MJo
	 Q3GI7iMhBZfCNQYFWqaec2GlanNXZ9dkyUrjx/IdBUCf0WghaDU1JwWEjwZpIucZt5
	 3r0KqLKrTn9Gw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: dvb-core: fix double dvb_device_put() in __dvb_frontend_open()
Message-ID: <1e0e7f47-1fbd-48d4-8f9e-171d19660d37@mail.kernel.org>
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
Date: Sun, 29 Nov 2026 02:17:13 +0000 (UTC)

Opening a DVB frontend device in write or read-write mode can trigger a
reference count underflow and slab-use-after-free on struct dvb_device when
__dvb_frontend_open() fails after dvb_generic_open() has succeeded.

BUG: KASAN: slab-use-after-free in dvb_device_open+0xc4/0x340
drivers/media/dvb-core/dvbdev.c:99
Read of size 8 at addr ffff88802d61c618 by task syz.0.20/6514
Call Trace:
 <TASK>
 dvb_device_open+0xc4/0x340 drivers/media/dvb-core/dvbdev.c:99
 chrdev_open+0x4d9/0x600 fs/char_dev.c:413
 do_dentry_open+0x80e/0x1360 fs/open.c:1000
 </TASK>

Freed by task 6512:
 kfree+0x1c7/0x650 mm/slub.c:6930
 dvb_free_device drivers/media/dvb-core/dvbdev.c:616 [inline]
 kref_put include/linux/kref.h:65 [inline]
 dvb_device_put drivers/media/dvb-core/dvbdev.c:629 [inline]
 dvb_device_open+0x2b8/0x340 drivers/media/dvb-core/dvbdev.c:113
 chrdev_open+0x4d9/0x600 fs/char_dev.c:413

In dvb_device_open(), a reference to dvbdev is acquired via
dvb_device_get(dvbdev) before invoking file->f_op->open(), and that
reference is dropped via dvb_device_put(dvbdev) if file->f_op->open()
returns an error. Inside __dvb_frontend_open(), dvb_generic_open() only
decrements the open-user counters (dvbdev->readers or dvbdev->writers and
dvbdev->users) without taking an extra reference. When a later step in
__dvb_frontend_open() fails, such as mdev->enable_source() jumping to err2
or dvb_frontend_start() returning an error (for instance -EINTR due to a
pending signal) and jumping to err3, the unwind path called
dvb_generic_release(). Because dvb_generic_release() also calls
dvb_device_put(dvbdev) in addition to restoring the user counters,
dvb_device_open() then dropped the reference a second time on the error
return. Since a registered struct dvb_device starts with a reference count
of 2 (held by fepriv->dvbdev and dvb_minors[minor]), two such failed open()
calls drop the refcount to zero and free dvbdev while dvb_minors[minor]
still points to it, causing a use-after-free when the next open() reads
dvbdev->fops in dvb_device_open().

Fix this by replacing the dvb_generic_release() call on the err2 error path
in __dvb_frontend_open() with direct restoration of dvbdev->readers or
dvbdev->writers and dvbdev->users, leaving the reference drop to
dvb_device_open(). Also update the kernel-doc comment for
dvb_generic_release() in include/media/dvbdev.h to clarify that it drops
the dvb_device reference and must only be called from a release() callback
rather than to unwind dvb_generic_open() on an open() error path.

Fixes: a2dd235df435 ("media: dvbdev: drop refcount on error path in dvb_device_open()")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+1eb177ecc3943b883f0a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1eb177ecc3943b883f0a
Link: https://syzkaller.appspot.com/ai_job?id=2d06106e-d292-4b44-989b-bb8a968787d4
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Dan Carpenter" <dan.carpenter@linaro.org>
Cc: "Hans Verkuil" <hverkuil+cisco@kernel.org>
Cc: "Ricardo Ribalda" <ribalda@chromium.org>

---
diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f..99414a90f 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -2834,7 +2834,11 @@ static int __dvb_frontend_open(struct inode *inode, struct file *file)
 	mutex_unlock(&fe->dvb->mdev_lock);
 err2:
 #endif
-	dvb_generic_release(inode, file);
+	if ((file->f_flags & O_ACCMODE) == O_RDONLY)
+		dvbdev->readers++;
+	else
+		dvbdev->writers++;
+	dvbdev->users++;
 err1:
 	if (dvbdev->users == -1 && fe->ops.ts_bus_ctrl)
 		fe->ops.ts_bus_ctrl(fe, 0);
diff --git a/include/media/dvbdev.h b/include/media/dvbdev.h
index e5a00d126..2bffe9672 100644
--- a/include/media/dvbdev.h
+++ b/include/media/dvbdev.h
@@ -349,8 +349,10 @@ int dvb_generic_open(struct inode *inode, struct file *file);
  * @inode: pointer to &struct inode.
  * @file: pointer to &struct file.
  *
- * Checks if a DVB devnode is still valid, and if the permissions are
- * OK and decrement negative use count.
+ * Checks if a DVB devnode is still valid, restores the open use counts,
+ * and drops the &struct dvb_device reference acquired by dvb_device_open().
+ * Must only be called from a release() callback, not to unwind
+ * dvb_generic_open() on an open() error path.
  */
 int dvb_generic_release(struct inode *inode, struct file *file);
 


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
