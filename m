Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824223;
	b=bHTfwPz9d+ynlb0pJnU0+1VsYwvv+z5gCpYMKgR+hGuh3D/gO9Yre5hwEMYtLZk+bNzo
	 dQXeLnvEfFkZKX/YrKXAGJwH0SUKNt7U40m/HBVcUahW/Jd81Gs7Bi2pp5SvWY1jIc4qI
	 wq9DoCxISyGUiB7RdN//I0vdMc0t6eZW0Q8IO/hMPInSR9muCnxSDTx2XcUl/OfYepTJP
	 egnTV48AUfWRpv0eTGBnjc5uFp46vmkh0kr90O7MjMYYUmVoTSsgJFuqp9m1dZMn7YECF
	 vzSuop2RrcN04bShaAP2tPYbPwilqWD0m1y0hFdQLkxl/4+1vwqJzQKoaY72CsRvYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8PquKNLBficsPPN1df37H8+MjdIz0dyxIgphgWf0InU=;
	b=5rAH2EeeNGjlAQsytMSZsEUFGJoEMbsc6yxVOKWymmoOzYs0rDW/tZFBlQ2PVr4KWFiR
	 7MveIZGSFKBj4loOXGzGdsOe8IX9dTrGZdaX53qUUU23aLnlXqr/8Ahd4FR6gT+jqehlC
	 +D8WBwtrYypibkyxg5jz9jEmFu9PJSR3iWsZZQ7SH2wfHObbBz1KKcSv1nUL5W9kT4UEi
	 tTgfx7RPe0rX7VdyOIgwDnjv3mLqbDGPBWOlFzFBaPVMvpfp3TThTORXM5rhHlBEqzjg6
	 YnuHHhJLpXsozFBBCRyRSl9RW3mM8L+cbL0+pKA4odflo8fKtDN3ceFBBNt8KpwVZ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CC1FCGfp;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2775606A31D
	for <syzbot@lists.linux.dev>; Wed,  9 Dec 2026 13:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2775606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CC1FCGfp
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so146799266b.1
        for <syzbot@lists.linux.dev>; Wed, 09 Dec 2026 05:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824221; x=1797429021; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PquKNLBficsPPN1df37H8+MjdIz0dyxIgphgWf0InU=;
        b=CC1FCGfpHem+w0SMD7xgsXdJq78Z0whznbnOUSayFsOToUMEgEQ5CY9voYkWUJPEbC
         QuzpxHRMAlndGDvnzb3tXTPpSm/6hGy9ajDtNC5qDaQY2oTKC6wqLYaCAZMdvO1hsz7f
         8hWZ5FMnLndvdcqo1kHyTj7wm6sLn3R3QsBsyULpJUaQ75K0hStGbJj+2ebl2f7y0zA+
         2GtqE56vlUUUd4yoeHwchZQgcB/piMOzP9HjWJJ1RsXVqSwOC16d172uOU3D8TWPFeOK
         s4adZy1n2goZ9FPyStrJZS276lLPbe+dEqWylAe5KSH/6AVHueroseE8VdZ56WBcHDY5
         5yxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824221; x=1797429021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PquKNLBficsPPN1df37H8+MjdIz0dyxIgphgWf0InU=;
        b=ysfZihL262Gza4x3kRQLdzQ7lkwjArr2NoV+7a0ZbILxuHwKjwhvjohO61ZHmCmGup
         Hl6Mh8wtF/n2OEa4QN4u+mVRBXxloMoC8U7c99m+hSirlbzjrFgDn0CLCZzPnY5OuVtj
         NTYJdkUwD6wuyNpuoTZszmmlsWMMKbLYmutltYu1C4doiZK4CV6d4umKJryk0Rh2U8br
         Zun13EHtYRKL+LvJ8Gv0SaErFB7Q8SO/D2Pa5ocgu61EXYS491157XSoEK9MEWHJrpQo
         G9d/P+ljfXm07yOZpcwMslyw+cftM/GpLACCBg79fRjzgrAaMOvqR4CD6cjaqOp5lx3E
         bV4A==
X-Forwarded-Encrypted: i=1; AL+hErFPQaDWd+SZYRRgtwFo2QQsG4Myair4JvMZTHyiDpm9kPZsG/pGRZzX/HXoscmX8hGZro6XJ+8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4Sl0ifCD9T8+D8QCigVvOf0gfI3r3jDHVEm13YDmQ3p4Zecyl
	dkAahwcTejJVitlSrvMTkY1AmrxKmfUNFU+HET90MZkfjchGkIur81hB
X-Gm-Gg: AZFdTZdhglZqOO55W6vNWZGtC7bFuX/8rHUTYMLlfyw5WYT3W8FdJiaWKYVl+dYYrpH
	uds2gl4ynrG0L++ksZd0I1459AIdyu/AO5UqbyAn/Yl6+2Hy4PiY4LnqyI26gxkJCotwX1ay5AR
	jHiNLx2bf2US0mEo6O4UIFYSBqlyMibJoe098fRmZ1WRhFZEIBH5HY80ghr7IRjUNnAaVyf7kdB
	JMLmCLk4EwnF56NbxtZU5EalzlIVj6XoWQ7cOchU8B4j3mxAtDqHv05DINlhi8rKumiXCINNGi3
	VwpfSuDxr5gpyQ/4ZCjTeo3F7oEZJ7xZhVbUTRYkPWjKkZWvMZDlZHudTWp86WnbVc7ka7o4W1X
	URjLLFQW5QBw/niXpk5OHbCv2CZqRG6kunqddmMrWrjI8SLNI27FbLIlWYP3mxIl8RoYzzJoFkc
	Jy2Is4mCopRJoiCirlP4xaZYRqnL8hH4oe3sRqMGgoiRTk7kJE1gwcwGKGBXcILo7p9mwweeUx1
	QjGyb7TBK+eMvR8bBaiq4eiCxvkJYazJd4vyo1OPk0RiurllENPvUtcJGc9WswLDu/dKoeG+kGd
	J+tLAPC2P/LJkhlt4kvvxGECtH0gz6Qo7/Eben3ykx+/frDTZtuQJrmfTUw=
X-Received: by 2002:a17:907:8a93:b0:c55:a4e6:a6 with SMTP id a640c23a62f3a-c55a4e618c3mr47656866b.48.1796824220809;
        Wed, 09 Dec 2026 05:50:20 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51ed2sm80960966b.60.2026.12.09.05.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:50:20 -0800 (PST)
Date: Wed, 9 Dec 2026 14:50:19 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v4] media: dvb-usb: reject short SU3000 control
 messages
Message-ID: <mqxkyd3dzkop3waor6dnolx55z7acy5hnwupvvfhjs5n6fdumc@ykedgqcu4vva>
References: <a1b8518b-4c57-45b6-997c-56925ee14e19@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a1b8518b-4c57-45b6-997c-56925ee14e19@mail.kernel.org>

#syz upstream

On Fri, Dec 04, 2026 at 09:21:07PM +0000, syzbot wrote:
> When user space issues an I2C_RDWR ioctl on an exposed I2C device
> (/dev/i2c-X) with a zero-length message (msg.len == 0), i2cdev_ioctl_rdwr()
> allocates the message buffer using memdup_user(), which returns
> ZERO_SIZE_PTR (0x10) for a length of 0. When su3000_i2c_transfer()
> subsequently processes the request, it accesses the buffer without checking
> its length, unconditionally dereferencing msg[j].buf[0] for
> SU3000_STREAM_CTRL commands. Dereferencing ZERO_SIZE_PTR leads to a general
> protection fault and KASAN null-ptr-deref report.
> 
> Oops: general protection fault, probably for non-canonical address
> 0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
> KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
> RIP: 0010:su3000_i2c_transfer+0x1aa/0xfc0
> drivers/media/usb/dvb-usb/dw2102.c:740
> Call Trace:
>  <TASK>
>  __i2c_transfer+0x7bf/0x1fe0 drivers/i2c/i2c-core-base.c:-1
>  i2c_transfer+0x1cb/0x2d0 drivers/i2c/i2c-core-base.c:2350
>  i2cdev_ioctl_rdwr+0x460/0x740 drivers/i2c/i2c-dev.c:306
>  i2cdev_ioctl+0x6a5/0x880 drivers/i2c/i2c-dev.c:467
>  vfs_ioctl fs/ioctl.c:51 [inline]
>  __do_sys_ioctl fs/ioctl.c:597 [inline]
>  __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:583
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x155/0x510 arch/x86/entry/syscall_64.c:84
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>  </TASK>
> 
> Commit d2ffc447cabb ("[media] dw2102: add support for Geniatech SU3000 USB
> DVB-S2 card") introduced the unvalidated buffer access in
> su3000_i2c_transfer(). Specifically, SU3000_STREAM_CTRL requires msg[j].len
> >= 1 to read msg[j].buf[0], and DW2102_RC_QUERY requires msg[j].len >= 2 to
> store the 2-byte query response into msg[j].buf.
> 
> Fix this by validating msg[j].len against each command's minimum required
> size in su3000_i2c_transfer() before accessing msg[j].buf, returning
> -EOPNOTSUPP on failure.
> 
> Fixes: d2ffc447cabb ("[media] dw2102: add support for Geniatech SU3000 USB DVB-S2 card")
> Reported-by: syzbot+d99f3a288cc7d8ef60fb@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=d99f3a288cc7d8ef60fb
> Link: https://syzkaller.appspot.com/ai_job?id=e7d2daf4-198f-475d-8981-f927ca9f5a56
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> To: "Igor M. Liplianin" <liplianin@me.by>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> v4:
> - Dropped changes to other i2c transfer callbacks
> (dw2102_serit_i2c_transfer, dw2102_earda_i2c_transfer, dw2104_i2c_transfer,
> dw3101_i2c_transfer, and s6x0_i2c_transfer) to scope the patch to
> su3000_i2c_transfer() only.
> - Updated the commit subject, description, and referenced commit title.
> 
> v3:
> - Guarded firmware write checks in dw2104_i2c_transfer() and s6x0_i2c_transfer() with msg[j].len >= 1 instead of returning -EOPNOTSUPP so zero-length messages fall through to the generic write path.
> - Removed the duplicate Fixes tag from the commit description body.
> https://lore.kernel.org/all/5c9e0753-cd9b-4a67-b31a-c84d01c701db@mail.kernel.org/T/
> 
> v2:
> - Clarified that zero-length memdup_user() returns ZERO_SIZE_PTR and dropped the reference to kmalloc_track_caller().
> - Documented the minimum required length for each guarded command across the transfer callbacks.
> - Described the msg[1].len access in dw2102_earda_i2c_transfer() as an out-of-bounds read when num == 1.
> - Clarified the history of the fixes, tying Fixes: d2ffc447cabb specifically to su3000_i2c_transfer().
> https://lore.kernel.org/all/c05e1655-d5b4-445d-aebf-e06ba6b44ad2@mail.kernel.org/T/
> 
> v1:
> https://lore.kernel.org/all/9dda9080-8d80-4504-95dd-0faef04af12d@mail.kernel.org/T/
> ---
> diff --git a/drivers/media/usb/dvb-usb/dw2102.c b/drivers/media/usb/dvb-usb/dw2102.c
> index 4fecf2f96..ad9c0374b 100644
> --- a/drivers/media/usb/dvb-usb/dw2102.c
> +++ b/drivers/media/usb/dvb-usb/dw2102.c
> @@ -737,6 +737,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
>  	while (j < num) {
>  		switch (msg[j].addr) {
>  		case SU3000_STREAM_CTRL:
> +			if (msg[j].len < 1) {
> +				num = -EOPNOTSUPP;
> +				break;
> +			}
>  			state->data[0] = msg[j].buf[0] + 0x36;
>  			state->data[1] = 3;
>  			state->data[2] = 0;
> @@ -745,6 +749,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
>  				err("i2c transfer failed.");
>  			break;
>  		case DW2102_RC_QUERY:
> +			if (msg[j].len < 2) {
> +				num = -EOPNOTSUPP;
> +				break;
> +			}
>  			state->data[0] = 0x10;
>  			if (dvb_usb_generic_rw(d, state->data, 1,
>  					       state->data, 2, 0) < 0)
> 
> 
> base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
> -- 
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> 
> See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
