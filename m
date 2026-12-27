Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346385;
	b=p9tOZLVhmys8bZTCfyOdeuhJ83BdPhO5MxWRSitIVsJzjld4NmFhhsM5ofeHpX1w1I8b
	 IT4uosj43s3ehLQD06oHs2WwNebv7hBOf6dmbWzxqs748PUkYP6u4r94f6yPzvUB7NM8z
	 3FkzoLt0HrfxncXsTcWPUmwoWYKUAU7h6FDACGKhldR83t7D5TkyRbEBnITi9IxHZedlW
	 yB7SJ+xoIBaBb33CuWTG0mNnTJSoXXedQVkZQWHtvp2m+ZKvHe4Dc4NpT8IY2RdpGCRgu
	 hk/KMZOqg2y7eOW2N4ZY2TZ4mz97oOKckD9RHKQgI1cHywC3V+QNDk0RP5/tC/pYLFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=a9ylAA3oEM8zM0SofxEyMflX6defxehKBa0gn0kwMCU=;
	b=oW8cFwJXQEVGGZpwohRCwCMCoPRFw0mqYh9nYxeJT4KK5Vjl7+B5bpHLcPc48BtIYXOS
	 FE7fmWnWO9cKefUi/FKKZHLbeQIVYZlmVZRPF0cLMY+GYZx3bYoXAAfZJgzbC0lNZDoGb
	 pwvWhINT4qRQeFtKDFSjRn9pvBS5d/+RJ5SfnMBbSIbxLDqe5qZjgOZtEjN20sK8KGijI
	 nBBcnj7TuZpvQUMXugmHnTXD9Vd1wceRKD75ESty4jwisysKDUKjV70KxvD5pvVwUyybq
	 30iNlzFwdqoj7x/9PoirTwZGVLweMOgSPnwPzTOfANsS2QC2CGvICcTcFSMNW+00T7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyMeIefk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 85B23606A31A
	for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 04:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyMeIefk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1CC1D1F000D9;
	Sun, 27 Dec 2026 04:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798346385;
	bh=a9ylAA3oEM8zM0SofxEyMflX6defxehKBa0gn0kwMCU=;
	h=From:To:Cc:Subject:Date;
	b=UyMeIefkvQ0lUV7pFk3YkxyH1k7g5+VX2sb4Yvev50+0cWLFj0sh/Pt7AgVU6PLyL
	 s7UVCx+PUP1xBFdthRfP7qTHv8Gac1QcEBYHrGohW6I+1tVcZJiECV5sZcRX5h03jE
	 0MWoUh6JSg1TsY94RtpM9N599jyjv8DJ0a3U2VGCyl1qXadrIXYaTF0OBSjECfPeU+
	 jSJmp4YZaKnq8eOJ91QNq6EyrUFfn24R/cZw8YioITFlTpCLbTfYfVdhiYw0U+4ydf
	 YuSic36Ad402LOMlSGD0iH7KYL7kdApI2VNpv7gqVv4FoKUv7F1tNDR65vp7UFHEfR
	 /qQYcIHzjhdvA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: dvb-usb-v2: fix double free of URBs on allocation failure
Message-ID: <8949190a-ce6a-4aa2-a29f-46343ea4ed05@mail.kernel.org>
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
Date: Sun, 27 Dec 2026 04:39:45 +0000 (UTC)

In usb_urb_alloc_isoc_urbs() and usb_urb_alloc_bulk_urbs(), when
usb_alloc_urb() fails partway through allocating the stream URBs, the error
path frees the previously allocated URBs with usb_free_urb() but leaves
their dangling pointers in stream->urb_list[] and leaves
stream->urbs_initialized non-zero. When probe unwinds through
dvb_usbv2_exit() and usb_urb_exitv2(), or during later cleanup after a
failed reconfiguration in usb_urb_reconfig(), usb_urb_free_urbs() calls
usb_free_urb() on those already-freed URBs again, triggering a KASAN
slab-use-after-free in usb_free_urb().

Set stream->urb_list[i] to NULL after calling usb_free_urb() in
usb_urb_free_urbs(), and replace the manual rollback loops in
usb_urb_alloc_bulk_urbs() and usb_urb_alloc_isoc_urbs() with a call to
usb_urb_free_urbs() (removing the now-unused loop variable j from
usb_urb_alloc_bulk_urbs()). Because stream->urbs_initialized is incremented
only after each URB is initialized, usb_urb_free_urbs() frees the
previously allocated URBs, clears their pointers, and resets
stream->urbs_initialized to 0, making subsequent calls to
usb_urb_free_urbs() safe no-ops. The usb_urb_killv2() call inside
usb_urb_free_urbs() is also a no-op here since stream->urbs_submitted is 0
during usb_urb_initv2() and after the preceding usb_urb_free_urbs() call in
usb_urb_reconfig().

Also require stream->urbs_initialized == props->count in the early-return
check of usb_urb_reconfig(). Because usb_urb_reconfig() copies props into
stream->props before allocating URBs, a failed reallocation leaves
stream->props matching the requested parameters with
stream->urbs_initialized reset to 0; without this check, a subsequent call
with the same props would return 0 without reallocating the URBs.

Fixes: 6e3a5daa6ee7 ("[media] dvb_usb_v2: try to remove all adapters on exit")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+5daa12b1c3e39056b99f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5daa12b1c3e39056b99f
Link: https://syzkaller.appspot.com/ai_job?id=be899a0c-da0f-465c-b29a-7ba2449c08ee
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Antti Palosaari" <crope@iki.fi>

---
diff --git a/drivers/media/usb/dvb-usb-v2/usb_urb.c b/drivers/media/usb/dvb-usb-v2/usb_urb.c
index 2ad2ddeaf..e59638db7 100644
--- a/drivers/media/usb/dvb-usb-v2/usb_urb.c
+++ b/drivers/media/usb/dvb-usb-v2/usb_urb.c
@@ -126,6 +126,7 @@ static int usb_urb_free_urbs(struct usb_data_stream *stream)
 					__func__, i);
 			/* free the URBs */
 			usb_free_urb(stream->urb_list[i]);
+			stream->urb_list[i] = NULL;
 		}
 	}
 	stream->urbs_initialized = 0;
@@ -135,7 +136,7 @@ static int usb_urb_free_urbs(struct usb_data_stream *stream)
 
 static int usb_urb_alloc_bulk_urbs(struct usb_data_stream *stream)
 {
-	int i, j;
+	int i;
 
 	/* allocate the URBs */
 	for (i = 0; i < stream->props.count; i++) {
@@ -143,8 +144,7 @@ static int usb_urb_alloc_bulk_urbs(struct usb_data_stream *stream)
 		stream->urb_list[i] = usb_alloc_urb(0, GFP_ATOMIC);
 		if (!stream->urb_list[i]) {
 			dev_dbg(&stream->udev->dev, "%s: failed\n", __func__);
-			for (j = 0; j < i; j++)
-				usb_free_urb(stream->urb_list[j]);
+			usb_urb_free_urbs(stream);
 			return -ENOMEM;
 		}
 		usb_fill_bulk_urb(stream->urb_list[i],
@@ -173,8 +173,7 @@ static int usb_urb_alloc_isoc_urbs(struct usb_data_stream *stream)
 				stream->props.u.isoc.framesperurb, GFP_ATOMIC);
 		if (!stream->urb_list[i]) {
 			dev_dbg(&stream->udev->dev, "%s: failed\n", __func__);
-			for (j = 0; j < i; j++)
-				usb_free_urb(stream->urb_list[j]);
+			usb_urb_free_urbs(stream);
 			return -ENOMEM;
 		}
 
@@ -274,7 +273,8 @@ int usb_urb_reconfig(struct usb_data_stream *stream,
 	}
 
 	/* check if all fields are same */
-	if (stream->props.type == props->type &&
+	if (stream->urbs_initialized == props->count &&
+			stream->props.type == props->type &&
 			stream->props.count == props->count &&
 			stream->props.endpoint == props->endpoint) {
 		if (props->type == USB_BULK &&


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
