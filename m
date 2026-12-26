Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798279695;
	b=zoPMcoYVs1rfWOv1Q5pxvhf31EE7UrBT9btXBZS2+5bbLYOyTyGeuRKr8ZYSfvr6NPQa
	 7nWa7NTH1HD/RuoMiRKUF9sF/8aoDCit6PbgDiaIDD+WUijW+vIlmoD2gyS9p7JsymKWl
	 CnRba3KRxbBTY8eP03takxoMx7PWt4k+3vj9/QnC5pw2trUWoRmCKZCyv+EnL7xW0KDGI
	 rxZvmezzDls45ZZz1y/i6Sorh6wez73vuqCttQKxnZasab9ag8u+u+DYRwvhCJW3OB4fY
	 0ZOfMid8t6MjR51/r/iosB3ghLcnfQqWKsiL8qwJZ4wEKQw4Binl/dvxRxACeE6Wqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=4/G4wv8zBpGFqPS9yLd2IrgxGwTewCrdQdhchreWXEE=;
	b=TyWlPqQpRlyxwrAUXh5PYgbxYzwJa9LACIVIVoQ5I75CiS/s0pIfJ27KOdkPyJm62NMa
	 jotZbdiKTB+ESKxwPBHJ8m9Gf6UqlOsWq3LGhgKT43r54LBlkC+s6T1cLo1sPUf4M2vMI
	 g7wh9NfdassTBBu1WPY/sTOdzcRTcVCR4nBKHQ/GbHb2tzKPPB2RTZXE/gTxufx7RSzu/
	 sleTeibKdspBs+lS035q/X7EitJSaJv2MwSBQ55m9TmFmpzy4gZ4PqNJ9rvyZypCEscvq
	 ctw1x2IYCoT20A7MyuhdNfqiC/kjxcBYFjJb2kJ/OMSaczcPoCKurfzA0cuskKImKgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmtmBFWw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E1627606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 10:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmtmBFWw
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5E49C1F000D9;
	Sat, 26 Dec 2026 10:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798279694;
	bh=4/G4wv8zBpGFqPS9yLd2IrgxGwTewCrdQdhchreWXEE=;
	h=From:To:Cc:Subject:Date;
	b=QmtmBFWwq/Lgts+aih9WJ1Rg/4PfKWTVcMmTwFVlzuKMG81A731Elo691eUdw9jGf
	 wK+EgcfwonBL1/Fp32XWQN20y3MkaL3BTWqVnU4/CfdxtY/F56z2EFxlKasecH+0a3
	 qrnCL9kIbiYGngAlFZfYOieriMcxQBx8KGCz8h+aKcNFOKjbNsYghY/rC/bvnCpCAi
	 8Xoi1xlOLvCei1MWfBnLSTWFdpbvTXXfCgc8lj+oLsA4cNper5mZM1/9Jwa/lqsEhf
	 82vBheoaN2JX0nhsbCpiZE567G9CmDJCA3hbbOS4Q2cJEstG0rUBuEo0ZAtcwEVPLQ
	 S1P3u8ocO4u7A==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v2] USB: serial: ti_usb_3410_5052: zero-initialize ti_uart_config
Message-ID: <c8a97e94-2a88-4403-a52a-c490e36e265f@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 10:08:14 +0000 (UTC)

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
Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+81ea1410abbe256cb1d0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=81ea1410abbe256cb1d0
Link: https://syzkaller.appspot.com/ai_job?id=1033295a-6efd-4049-9ca4-39ddf69ed7f4
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: "Johan Hovold" <johan@kernel.org>
To: <linux-usb@vger.kernel.org>
To: "Linus Torvalds" <torvalds@ppc970.osdl.org>

---
v2:
- Removed the Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2") and Cc:
stable@vger.kernel.org lines from the commit description body.

v1:
https://lore.kernel.org/all/d9476c82-56c5-424a-a620-ba8f72a2c313@mail.kernel.org/T/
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
