Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244085;
	b=CsqEbpSq61bI8KyEGpBYTVVSI9/6u23/tCCX8uVO6KmMUz+TBydAVQwcQC//4qrfeLNd
	 PVpWGhXDxLvS3Bi2HimTv4bYY8Wtyw/GdHDMwMpQ1xWIKT+CDLwsVKurkVxGJW3wAE6On
	 a66BsTS++cU1wQ/MVZfFQQtOBg7FneyBlUQaj15A1dIPAFB2lw/CisC16j0iyMP3du24w
	 PhpjSb0dlyet6uITvd5ZEEvwmvKRkdW5NC1eTaY5xc04HXcNKDVWNQrFJWbWWitmZkalm
	 r8Wt+hJ6+apuwczGugOebNvRuFvXBY0D4E8+H6D29qe32AFnaK0AexFFerGtFLuwUhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=NMJBiY/3Wuh5ck9VGEQZeamSlgYbKUBRu8q5Gv4fU3s=;
	b=V1OeS4mkazCUSocAMmq48aplugYm0jBRvdPHABeMvyeg6X9cM18ut/N0z8ZDzvEr1tzg
	 myGvoOQCkB+EKdIWaM/mrVZnrALEHutNm2+a3LXh1unhqQNhi6mROe8nsoO6UGaahpMj6
	 YTznslzlJvqnJTFCCn8HRnNVfXq5bob9GqmyFNTqBS61AkuwrY9egJhnI2JZ2VDwE7yKj
	 xZIPo1ThlxM1V+iZ43t1CknPSs9o0Z+LFF2iA4lyRlaaRm4M/ZHLrJf0wZ150NuLoYwjR
	 EDHTHX2C27mfniXsucvnHMU3RInBywbnypP7cmjbvsd+Dx++LUk7hSuNhxUW9/FfNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQYvu6Bu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C502D606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 00:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQYvu6Bu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 570231F000D9;
	Sat, 26 Dec 2026 00:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798244085;
	bh=NMJBiY/3Wuh5ck9VGEQZeamSlgYbKUBRu8q5Gv4fU3s=;
	h=From:To:Cc:Subject:Date;
	b=bQYvu6BuwiG4hIzCqJIU2tNcWmDI3RYG96ge6+vTw+gshvxMA3n0WjdrVNEN0VB24
	 PupyG1VqKrJAwDHQuUqrOkloyPqea51b2C8Hw2iyCQVG2ndtC/8N9r20+Qee+llMfh
	 CeZ/hzsw1qpI/Uq6Sgm2pkd5HB0FhAgnxHIQZ49wV5L/ZTUQVULy3N4cHb/b7Db4CU
	 beY2apA4BuNRoYzBE5EuCrLIndyAwSbH7EkbP4OJejw5xAVTZsapnCnFEtSEqtoJIy
	 vXEMNTgL+fRF1btNzWQqZLOjfLYwqjcJSuCTKYg0VlXxUY+1nvFlkm0Xiog+mpyHCH
	 HZbn2Ds4Eyfag==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] USB: serial: ti_usb_3410_5052: zero-initialize ti_uart_config
Message-ID: <d9476c82-56c5-424a-a620-ba8f72a2c313@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 00:14:45 +0000 (UTC)

In ti_set_termios(), the 10-byte struct ti_uart_config buffer is allocated
with kmalloc_obj(*config), which does not zero the allocated memory. The
cXon (byte 7) and cXoff (byte 8) fields are only initialized when
I_IXOFF(tty) || I_IXON(tty) is true. When user space updates termios with
both IXON and IXOFF cleared, those two bytes remain uninitialized slab
memory, are read by dev_dbg() when enabled, and are sent to the USB device
via ti_port_cmd_out(port, TI_SET_CONFIG, 0, config, sizeof(*config)),
leaking two bytes of kernel heap memory over USB. This triggers BUG: KMSAN:
kernel-usb-infoleak in usb_submit_urb with bytes 7-8 of 10 uninitialized.

Replace kmalloc_obj(*config) with kzalloc_obj(*config) in ti_set_termios()
so the entire struct ti_uart_config buffer is zero-initialized on all paths
before it is logged or submitted over USB.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+81ea1410abbe256cb1d0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=81ea1410abbe256cb1d0
Link: https://syzkaller.appspot.com/ai_job?id=54c92218-d053-4e1e-8605-d4a1cc817dd8
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: "Johan Hovold" <johan@kernel.org>
To: <linux-usb@vger.kernel.org>
To: "Linus Torvalds" <torvalds@ppc970.osdl.org>

---
diff --git a/drivers/usb/serial/ti_usb_3410_5052.c b/drivers/usb/serial/ti_usb_3410_5052.c
index b3f00e315..89dcc0946 100644
--- a/drivers/usb/serial/ti_usb_3410_5052.c
+++ b/drivers/usb/serial/ti_usb_3410_5052.c
@@ -895,7 +895,7 @@ static void ti_set_termios(struct tty_struct *tty,
 	u16 wbaudrate;
 	u16 wflags = 0;
 
-	config = kmalloc_obj(*config);
+	config = kzalloc_obj(*config);
 	if (!config)
 		return;
 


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
