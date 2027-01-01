Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843746;
	b=id3shw60GcypzM8gCqJdTxSjH7D39yXMgy586ALPNkfrjhA0lDTsW9OMixBGOzesfqhW
	 ffupjbk+Rp4LBcShjRCBPCvzxhn8mmfuXeZT9N7h2WH88RWbGsiQMOVmmQbksF/4xLZmJ
	 71Mt9ruel7Qw06KYyC+1PLOG+ujZctdjpr8uEN3Scip3ZEC2xv2W9nS7Upo8L9Hn5xOgc
	 s02k1S93NPin1k1c9ZXFK4Lmy01YfzeyAvtu9loLSEzTfpvdjonr6QvPgzSLiQUY7J3eP
	 8F9lKuBVsaiAWjIWUTgdA3r2JtflUPiNIoR8glZX+f3Nc5EpZieq1Y/0VM3fwrFTrtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=CP6x3wMLI9KFQe0b/aNkuz2h5SjwZuibdO65OJg8OWQ=;
	b=IpndA/cH9thfNbNLsgjstoycWIvMvb9S5qbpSCgjn3mf8i+SrzN+ESG5AucJEM07TEUm
	 aq3snlsGErrJTi9ZfuEQIVTxR1I8TOv9dlciro9U0wyQDZ+zXI9FOFI/Ki+sLoUlSuMPw
	 mfz7oyUbFUlClN319jU3Z74qsukMmc0bousVfU2MSdiGZTqIkc/jNE1L/t4gdPYFEYlpH
	 RPT1FahUDL0zSjfAmNpC9ddTNzOyHMNJT7b0WYJKPfjfkocpRlSZhMP/vxo5KX3UMUwMb
	 jhQJRQjpcqJIm4s0zU0c2f9h6ll68f2kzSfqhbpVwuCRbc69KyRGr8o/3lZslj2TCzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJuN7cno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0A3D4606A31F;
	Fri,  1 Jan 2027 22:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJuN7cno
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4BE1C1F000C4;
	Fri,  1 Jan 2027 22:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843745;
	bh=CP6x3wMLI9KFQe0b/aNkuz2h5SjwZuibdO65OJg8OWQ=;
	h=From:To:Cc:Subject:Date;
	b=SJuN7cno1e5vwEqzwt2caa0n5TOAQuWplohJSEfUnWR12uwUZRZSpqiFaNEumYeIV
	 RXASI2G1LkV59BwIk4wVAnBhYYlTzwiAspUnSRF0d0O+7pN0U+kHqx9cBaIxtErJV3
	 f/5lXaBKD3beSIZP9zZ9cVpCSpyNAiEJpDQicPDMO/DHJ2G2B5TAvOdBZBgwfstE8D
	 vaybK1hLi9+PCM729Y3/oUTTt+kfeiA/Tnnni/7xi8vwm1xQrVbx1NWptPHPc5kSRg
	 /jSY21GkQZyYpuhKJhUpXHsXGox3H2lQ0l2ONxPwkWBEfaKThAHtGHCPG27fhnCKnc
	 UDnuxRmq1kweg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Chase Fiore <chasefiore@gmail.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Johan Hovold" <johan@kernel.org>, <linux-usb@vger.kernel.org>, "Linus Torvalds" <torvalds@ppc970.osdl.org>
Cc: nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH] USB: serial: ti_usb_3410_5052: zero-initialize ti_uart_config
Message-ID: <7e36aea0-4ca4-4529-a326-be8e4e083d82@mail.kernel.org>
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
Date: Fri,  1 Jan 2027 22:49:05 +0000 (UTC)

From: Chase Fiore <chasefiore@gmail.com>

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
Reported-by: syzbot+5787ec80ee492e6a02cc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5787ec80ee492e6a02cc
Link: https://syzkaller.appspot.com/ai_job?id=1033295a-6efd-4049-9ca4-39ddf69ed7f4
Signed-off-by: Chase Fiore <chasefiore@gmail.com>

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
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
