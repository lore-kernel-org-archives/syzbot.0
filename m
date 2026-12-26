Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260164;
	b=gVgjxysSlyJNduXUtrZgzVlMrvl0QwvZ5mknPgAL4L0HBI2sio727ENm3MmRgUy9Pywr
	 M0RaFmA6dpadJ2PP2LtptpSQST4+/U/6XVBsYvt7XJYKQiMqgAUkdEztPQiVC4pg8+WSy
	 CMhrQZsHgJwK3guwtMwGTQt6vUMCyMoSK1ss/hEtfolfQx2h4JX1rZYDydO2WyT/LkEGm
	 +qdl8LHb//+u1kyYsJoq+WobdHH4bmjt62d3WVnW2qnPfFP89JNSsj7eZzhF4CR8epazB
	 AuSrLscwWUvV5i87a84zixKzmHddvzWwhyunNRIz7t6EMmGB6l7yZr2Z4evnBSW8RyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=LXidFk6uNWg5qFBM0eBbVD5UJVtqQohOgdL9avl18OY=;
	b=XUJWEH0DHx1LR7CbaEaTeqaMz6h9qjaAw1aHWeq8CkjMG/Q9xIAXnaEHVZtM5e1m0xFm
	 8yYy6e7bwJ3xAwVNPxL/hMNz5hIYy0TXz4oLuDBqvgSmmzzNa7x1fKdoImXSTokyNNKTz
	 RjTByzKRPujqz3VVziZjNq13hBwl8J1E9E+TlQkFZU/ANVhvhY6pLqPxNEZjyMhyvfl9q
	 +8sA+1FREFjtsb3rkwV9g6dVuXTK5AdA7pqi38VTFpdkvIzWp2oIoIwqtDM7ACYj4BuCg
	 qHAIgd34G9iX8yu1q1AjDWFex+M3VNehH5FqzJULM0wlp6cub37VcwZCKUWGoCmcCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oss+XrhR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BF7ED606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 04:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oss+XrhR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4375E1F000DA;
	Sat, 26 Dec 2026 04:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260164;
	bh=LXidFk6uNWg5qFBM0eBbVD5UJVtqQohOgdL9avl18OY=;
	h=From:To:Cc:Subject:Date;
	b=Oss+XrhRijR2wQX9XDSSoNh0E2YDI4Ogzx1/eP2/iURKogS/+k440npfT1PF52gAw
	 ZIEMA6dY0GsKXm0gXio7zPOCeER+vGftrfVqYp+OjxdVB93sDmxo9CScQlL5hpFleJ
	 +vxi5H0e18Q+wROZg1ms5GAM4s1yk0W9kuFyuPI6TeHgSGUgQzxQ08uLbrU9VGKPOI
	 hlsX7PaRCK6yFVLtA6j5Roht0i5QdVav4d/th1lL+u5mohjJuXsr5uuL/KlAmVimbG
	 P4HnPL4fBY3cH5pTS1Vdnd76jFH8CKq9HfC8P70tDSre/bTjkAtmodo1afStAsp378
	 WOinNYRZWUeDg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] USB: idmouse: fix uninit-value read in idmouse_create_image
Message-ID: <f528b733-5e13-4f15-97f7-66cf4dd19573@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 04:42:44 +0000 (UTC)

In idmouse_create_image(), dev->bulk_in_buffer is allocated with kmalloc()
in idmouse_probe(), and only the leading image header bytes are initialized
before the bulk-read loop. When usb_bulk_msg() fails or a signal is pending
before IMGSIZE bytes have been read, the loop exits via break and execution
falls through into the right- and lower-border validation loops. Those
loops read uninitialized bytes from dev->bulk_in_buffer, triggering a KMSAN
uninit-value report in idmouse_create_image() called from idmouse_open(),
and can overwrite the actual error code in result with -EAGAIN.

In addition, commit bce2b0539933 ("usb: idmouse: fix an uninit-value in
idmouse_open") moved the reset label below the border validation loops to
avoid running them after ftip_command() failures. That left the bulk-read
loop error exits falling into the border checks, and caused border-check
failures returning -EAGAIN directly to skip resetting the sensor with
FTIP_RELEASE.

Replace break with goto reset on both error exits of the bulk-read loop so
border validation only runs after a full image has been read and the
original error code is preserved. Also replace the direct -EAGAIN returns
in the right- and lower-border checks with setting result to -EAGAIN and
jumping to reset, so ftip_command(dev, FTIP_RELEASE, 0, 0) runs on all
failure paths.

Fixes: 4244f72436ab ("[PATCH] USB: upgrade of the idmouse driver")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+ead71ad8b6cdb30347c5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ead71ad8b6cdb30347c5
Link: https://syzkaller.appspot.com/ai_job?id=174152b6-fd63-4222-97aa-7966db146daa
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: <linux-usb@vger.kernel.org>
To: "Florian Echtler" <echtler@fs.tum.de>
Cc: "Johan Hovold" <johan@kernel.org>

---
diff --git a/drivers/usb/misc/idmouse.c b/drivers/usb/misc/idmouse.c
index 3e37adf2b..41435653c 100644
--- a/drivers/usb/misc/idmouse.c
+++ b/drivers/usb/misc/idmouse.c
@@ -169,25 +169,31 @@ static int idmouse_create_image(struct usb_idmouse *dev)
 				dev->bulk_in_size = dev->orig_bi_size;
 				result = -EAGAIN;
 			}
-			break;
+			goto reset;
 		}
 		if (signal_pending(current)) {
 			result = -EINTR;
-			break;
+			goto reset;
 		}
 		bytes_read += bulk_read;
 	}
 
 	/* check for valid image */
 	/* right border should be black (0x00) */
-	for (bytes_read = sizeof(HEADER)-1 + WIDTH-1; bytes_read < IMGSIZE; bytes_read += WIDTH)
-		if (dev->bulk_in_buffer[bytes_read] != 0x00)
-			return -EAGAIN;
+	for (bytes_read = sizeof(HEADER)-1 + WIDTH-1; bytes_read < IMGSIZE; bytes_read += WIDTH) {
+		if (dev->bulk_in_buffer[bytes_read] != 0x00) {
+			result = -EAGAIN;
+			goto reset;
+		}
+	}
 
 	/* lower border should be white (0xFF) */
-	for (bytes_read = IMGSIZE-WIDTH; bytes_read < IMGSIZE-1; bytes_read++)
-		if (dev->bulk_in_buffer[bytes_read] != 0xFF)
-			return -EAGAIN;
+	for (bytes_read = IMGSIZE-WIDTH; bytes_read < IMGSIZE-1; bytes_read++) {
+		if (dev->bulk_in_buffer[bytes_read] != 0xFF) {
+			result = -EAGAIN;
+			goto reset;
+		}
+	}
 
 	/* reset the device */
 reset:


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
