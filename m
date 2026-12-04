Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419267;
	b=PU52ZNyiOy/VCdXvNCTwPCvGWUIWfVxTqRTpcDJm6/p7BYBLizmjBWKF4IhKAOFrBvjV
	 dhz8azr+NBoP32yB++f1MGaiQPz+ldo0B61iXiuTxjueIjjNRCU1/06TjKTVTMPL0VvGN
	 PqiYRvXz72n8LNAt5clDxzGShilJhmz0HgHPOX3wmOOR736VEstO6J0Hl836tqHw4X//f
	 fwy9G+YrhL6xEdEbz5kIk01rMZKkxMwn1jr5lJ8pzrQMaatkVRqsSrCX4D6nm/tzcLfrY
	 772xAz5v4OmcpB8xhooS9dFQcuy6Jyw91+pR+lU65VGu4vXmSKfaXgGDQ069FKpKfkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=qZvzKSTfKoOC5bV1FdAVcJHB8ENCYtB4SVWr9fKWvLE=;
	b=dNp/7po03vM5NARzr2YrUouQgU+z9Ap/phyxODV0IKwN70S7nMcpbyYEKbXnj4UOCJyY
	 7aOPMOMVLMCaZxLcf6ZT2OI303TJGGv+MQHuIz/zwOOJILgTy6lqoKosEH1UYZJL6X0Hi
	 NMHW/YDLqtno3tMRf68VNDJPTHa2nuHzTNr7/cgO59kmIBh4x2FGaVXJcGSGoGqXXzolw
	 43F4GdSOOq88uD1ULsRYky2MEuTC8BxcHp0hdfrojYPnlVzkfpXw64QEQbThH6ORLiQG1
	 AHDZNQoyE+JH3Xmlhj/FQR57P8odI1ONkgNLyaLC2sl2XCvrrYIG5DImE/ppcCFl/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L96QfvTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C734C606A32C
	for <syzbot@lists.linux.dev>; Fri,  4 Dec 2026 21:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L96QfvTf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 468DC1F00936;
	Fri,  4 Dec 2026 21:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419267;
	bh=qZvzKSTfKoOC5bV1FdAVcJHB8ENCYtB4SVWr9fKWvLE=;
	h=From:To:Cc:Subject:Date;
	b=L96QfvTfR9Z5iPOB1U+9YX8r65mICNy6uOv7uWfq5pmmK5+Os6Y4bOZ9qYozmN/7P
	 LABZqEQRADNqlfcHfhhnX71U7AhrYyZrEORQpUndD9sX7avcXJnLXhqG5s5Ufm1OAj
	 FrZhutlEYnXnrtlBtv57BDY0NlNmBX2lELDGOPPjJWxRLDtRQU52QHzxJwvVo21G1c
	 F0xjGnyNGzuEvEfX9D7E/3haEruQZQ+8uHkmFcRsN8FVog3Y6mvxhCRZ6hI/aQjh6Z
	 VSfGbYPJdRO97pqb1tKzlc7tcK55HF7UsaJ0QOvc4FqwJBnaDNGG09fflXzU2FgLSI
	 AybW2rG0nZa2w==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v4] media: dvb-usb: reject short SU3000 control messages
Message-ID: <a1b8518b-4c57-45b6-997c-56925ee14e19@mail.kernel.org>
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
Date: Fri,  4 Dec 2026 21:21:07 +0000 (UTC)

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
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Igor M. Liplianin" <liplianin@me.by>
Cc: <linux-kernel@vger.kernel.org>

---
v4:
- Dropped changes to other i2c transfer callbacks
(dw2102_serit_i2c_transfer, dw2102_earda_i2c_transfer, dw2104_i2c_transfer,
dw3101_i2c_transfer, and s6x0_i2c_transfer) to scope the patch to
su3000_i2c_transfer() only.
- Updated the commit subject, description, and referenced commit title.

v3:
- Guarded firmware write checks in dw2104_i2c_transfer() and s6x0_i2c_transfer() with msg[j].len >= 1 instead of returning -EOPNOTSUPP so zero-length messages fall through to the generic write path.
- Removed the duplicate Fixes tag from the commit description body.
https://lore.kernel.org/all/5c9e0753-cd9b-4a67-b31a-c84d01c701db@mail.kernel.org/T/

v2:
- Clarified that zero-length memdup_user() returns ZERO_SIZE_PTR and dropped the reference to kmalloc_track_caller().
- Documented the minimum required length for each guarded command across the transfer callbacks.
- Described the msg[1].len access in dw2102_earda_i2c_transfer() as an out-of-bounds read when num == 1.
- Clarified the history of the fixes, tying Fixes: d2ffc447cabb specifically to su3000_i2c_transfer().
https://lore.kernel.org/all/c05e1655-d5b4-445d-aebf-e06ba6b44ad2@mail.kernel.org/T/

v1:
https://lore.kernel.org/all/9dda9080-8d80-4504-95dd-0faef04af12d@mail.kernel.org/T/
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
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
