Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824505;
	b=FMJEcXXLgf4/Q8C9FCNfxylW/YboRBVeXLYTICJcF45Ki57R2Kgep1XAvXWoJKerk75e
	 cqsA4hbidDcHGGx8akoQhkOC5y/W3dFCEt0oQx1FuH89lDZ3hwbW9HJEJ5ufXee90gzOU
	 /6YthSw88+fuWX5p9GwPsdrqnKFBWbvnGpr/TpapE3N1CFD7QXONUwbpXTQBv0XJvx6H7
	 UJcN9Ztk3ia/dFfu3yImdNObYfPWfEtuk4QfNoRRhRrVXz5I5taoh+PCGr0RXHb9AkxFq
	 PmuDkPjjlKgbGyCQg+/3qqStOHy4UR4bkAkUeE/fed4HZjb8YRy/+lSJfct/YXH4oCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=KhB3yFA4gN5/Ko9Kv+mRMX1rdKnNBfrDT1GeYz3b6AA=;
	b=nQfNuCva5u4kzg8/XvA2Y2Vqlzwz/DCJiGp2YK3BhpA+K9iJWx6kIpJmHwtghXdXQxCO
	 Y6j/oHRgxDKrHFCCKoahlaNpxkegQQiFdOtNLnD1iNti6M3QvcFvn8hmlDV31js/1p/WM
	 OiU0zYHOQFjhUd/BjkizXBWzMU6RO9KBoRRuu0kxXUCpdOcOW4mHT/e/205JGK4wlSm2D
	 om2k6JbmKBsyQ9bL5dLWkLONdeZu03aMmJPad9oLQqeXg7ijVQQQbn0SZYbBC6n1CW2Ie
	 9g1J1CFq3SZuwM2gLLoNCULDTcSzQhozg5PFAyW9zyu/rTC7Xzv3ykPL2jZXRSKZxWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQBC1Vlc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DB71E606A330;
	Wed,  9 Dec 2026 13:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQBC1Vlc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 44C5E1F0092B;
	Wed,  9 Dec 2026 13:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824505;
	bh=KhB3yFA4gN5/Ko9Kv+mRMX1rdKnNBfrDT1GeYz3b6AA=;
	h=From:To:Cc:Subject:Date;
	b=WQBC1Vlckgh+PEOxk4TkrbnJ55CVLBIhpZeSNiDNqCLMRN8x5A8xAu6VufVJTp5sT
	 CVbhIGAUDrPXmijrzy0Lj9VAszd9sc2T3XmeVFwE6uqqzn78eDBHSCqbezmoWasTe5
	 ReGvyiVuL8GelZCb3beemAvRF8iOXJdGR5ALefF2XiE8KANLGXJViT2E0ZA3W5bv4H
	 fjFdygVolkc0jGu12rSszLyLUvaxv2xiqxk4HZo5mkpx1hsXYpskYn2DiodZMTJlOy
	 HonpLHgKmFPD6FdQa791DOfHpD3zFUyOKfEJoKtWK2Gx6zPPeIn871b8/3fWy3pdoN
	 ttYQIq5xhE/9A==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Bart Chronowski <immersa.bartosz.chronowski@gmail.com>, <linux-media@vger.kernel.org>, "Mauro Carvalho Chehab" <mchehab@kernel.org>, "Igor M. Liplianin" <liplianin@me.by>
Cc: linux-kernel@vger.kernel.org, syzbot@lists.linux.dev
Subject: [PATCH] media: dvb-usb: reject short SU3000 control messages
Message-ID: <7bb4083a-73d4-444f-a15b-25b936126de0@mail.kernel.org>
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
Date: Wed,  9 Dec 2026 13:55:05 +0000 (UTC)

From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>

When user space issues an I2C_RDWR ioctl on an exposed I2C device
(/dev/i2c-X) with a zero-length message (msg.len == 0), i2cdev_ioctl_rdwr()
allocates the message buffer using memdup_user(), which returns
ZERO_SIZE_PTR (0x10) for a length of 0. When su3000_i2c_transfer()
subsequently processes the request, it accesses the buffer without checking
its length, unconditionally dereferencing msg[j].buf[0] for
SU3000_STREAM_CTRL commands. Dereferencing ZERO_SIZE_PTR leads to a general
protection fault and KASAN null-ptr-deref report.

Oops: general protection fault, probably for non-canonical address
0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
RIP: 0010:su3000_i2c_transfer+0x1aa/0xfc0
drivers/media/usb/dvb-usb/dw2102.c:740
Call Trace:
 <TASK>
 __i2c_transfer+0x7bf/0x1fe0 drivers/i2c/i2c-core-base.c:-1
 i2c_transfer+0x1cb/0x2d0 drivers/i2c/i2c-core-base.c:2350
 i2cdev_ioctl_rdwr+0x460/0x740 drivers/i2c/i2c-dev.c:306
 i2cdev_ioctl+0x6a5/0x880 drivers/i2c/i2c-dev.c:467
 vfs_ioctl fs/ioctl.c:51 [inline]
 __do_sys_ioctl fs/ioctl.c:597 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:583
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x155/0x510 arch/x86/entry/syscall_64.c:84
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Commit d2ffc447cabb ("[media] dw2102: add support for Geniatech SU3000 USB
DVB-S2 card") introduced the unvalidated buffer access in
su3000_i2c_transfer(). Specifically, SU3000_STREAM_CTRL requires msg[j].len
>= 1 to read msg[j].buf[0], and DW2102_RC_QUERY requires msg[j].len >= 2 to
store the 2-byte query response into msg[j].buf.

Fix this by validating msg[j].len against each command's minimum required
size in su3000_i2c_transfer() before accessing msg[j].buf, returning
-EOPNOTSUPP on failure.

Fixes: d2ffc447cabb ("[media] dw2102: add support for Geniatech SU3000 USB DVB-S2 card")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+d99f3a288cc7d8ef60fb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d99f3a288cc7d8ef60fb
Link: https://syzkaller.appspot.com/ai_job?id=e7d2daf4-198f-475d-8981-f927ca9f5a56
Signed-off-by: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>

---
diff --git a/drivers/media/usb/dvb-usb/dw2102.c b/drivers/media/usb/dvb-usb/dw2102.c
index 4fecf2f96..ad9c0374b 100644
--- a/drivers/media/usb/dvb-usb/dw2102.c
+++ b/drivers/media/usb/dvb-usb/dw2102.c
@@ -737,6 +737,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 	while (j < num) {
 		switch (msg[j].addr) {
 		case SU3000_STREAM_CTRL:
+			if (msg[j].len < 1) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = msg[j].buf[0] + 0x36;
 			state->data[1] = 3;
 			state->data[2] = 0;
@@ -745,6 +749,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 				err("i2c transfer failed.");
 			break;
 		case DW2102_RC_QUERY:
+			if (msg[j].len < 2) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = 0x10;
 			if (dvb_usb_generic_rw(d, state->data, 1,
 					       state->data, 2, 0) < 0)


base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
