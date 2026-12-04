Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387562;
	b=npGttFf2G9boslBC0YmAW7KG1F4dgm6/VGNJC/4UaK2D+J+787SJ5VCGV/zHDfBkh0E1
	 jMW5bNlEfEzuTcaHjxMxLtB+70q/Afc3agkzj8PokTBxI7cEOjyYTIiKQKsT4dSEZRrU9
	 7qBkNhxn2Ra4O7WK8q7PQGWAlEg2Bo4DnlRUgvRH6R+Cp2RcfhUWt2jqq9eK7nS1hxaFn
	 oa3UEkJeznzMjOXb0fINCEq1gKdlLUKWz0W8V6LE7FDl2agYfLCYL2D5ljhkoLZ2ZsHiR
	 OysUJ77dGmU/y8zNDfc0maPicz0e5IFqLcyHO88sFwsU9PhD2TYfPC6Qd4WCXFKPR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4m2urJTGAI1j+ZChDKEA7e/R9QO5jVqNrAh8BqoZGLo=;
	b=bleMif36nNOemgewPlhR8/uA74Y+UkEHSv/iJ/C+lW/8K5Q01xH8ySSqGZFBLcniu1Wv
	 yJFAGP4I0Hzkp2/6rQgwF4QlP4NZixiG5KmkvodLIJThP2uxl+pEb1mK4eE6QLsw7ip9s
	 J7ZADy2VNB28tPxd1Ik/d2U8W8QZcW1koIMvrunquYU7jdDA7gwG7TIw868Kr+AmvGC74
	 uLgmJK7OarCez+9AQrcvsBrn7e6TqUP9kFGn8tUZHBFpIIMrMhKSyAvBGLv/kdu52+DQk
	 AVP92/3ZF2aBeevWosWlv0zQ72EXOKbSK1RzWnpQyP28DTTc/GopVhe3rs0NgIHfmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V45ew9QM;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D88606A322
	for <syzbot@lists.linux.dev>; Fri,  4 Dec 2026 12:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V45ew9QM
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50933bdf4bso179583166b.1
        for <syzbot@lists.linux.dev>; Fri, 04 Dec 2026 04:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387560; x=1796992360; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4m2urJTGAI1j+ZChDKEA7e/R9QO5jVqNrAh8BqoZGLo=;
        b=V45ew9QM/s06LoBi/NDIv4MHbz6+nTBt3oakVqxVErMET4KAMKzFsfVvxcYNKKhmvA
         /kkkOV4B6xMHJitNlECNui9jUWCOQMxHwIabgpTKpnQ3oYHQkH5hi3WfOgb4LmUdlPim
         rpB8LpSP+h+qHS18nWDd65+7t2lhJQIUwWfqoT6PqA28ye4e9hd2MMcob8ttWAU6hj+5
         87wozeg2xCr6Y23BB/e60kFAoTtRtGByZEb7OwtP/uK0k6pHR6a55gxMqUMflJF0M+cF
         479YVJHfZ1kvaNIlJC2vxEtUKRE9ip3gSe850IaCo1GZmgwDNvQykQ77Dy31JuHvKzkf
         i2uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387560; x=1796992360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4m2urJTGAI1j+ZChDKEA7e/R9QO5jVqNrAh8BqoZGLo=;
        b=uuVqXu6gyf+3iMRUmm8DUcl91Rs/RDzMssxZJMBUEoGWmLJNiSndoIPag+JqLee+xJ
         nXb0AlUZnCb+KfV7//IRDhNh5IPKUGFvTYSgXLDy/fqWVTD2q19IZR3WCk0fh8ZE+jwh
         imZlKc3gxlagQhtcDr4caYlsGnt4o1+yi52421QUQzK81/f/5gFb4gUuL1FlpxW3jTxB
         coPmgJS5eUTPjIBvUkSjl05MqA9dqIn7DU4Ea8BXYEQf8T/wcbd2Y7e+VU+aN4AxTK9u
         F9ZkBgDjRXW54v+d5uFRI8nDsseZolpnBpQNoweKgLaoHlBDAn0pc+NejVZaWqSSfSmj
         MPQw==
X-Forwarded-Encrypted: i=1; AL+hErHo+KkYyRn07oLh78Avl43L4B0vxs/fsd2TANXy5kM3Qs0UfPXaDNZtkNXKLlb2gfHTBgtpj2c=@lists.linux.dev
X-Gm-Message-State: APuU4Z99qyxvxPGgJRTcXMVHoJhrfrA0ZkX1eF9qJuoimsbYur0Kf8k7
	vnaOmaac4NML+5RAeNm5ocIg7rLelKKmsJ2hHMgXEYFuzbHO6G7HJxoNmAyiTw==
X-Gm-Gg: AZFdTZd++6AaNkV2oLAy4Sqj8YrK56SPutUvuZ1BRUSVlOJAzZeZLModSA1G8QIX0y4
	hhcgahKXScd7/18YFhrqOC3RMfjUxnH3p0w5VuJT75KQfwsbLHexIW7lRtVLFsFv1Mm/ILuT20i
	93TxdZRFaqLHaIbvaIA96Xq13k8+pKlEVzpLBZFh+7zPHtVT/Z+X4cA7POmYBGjUqC9U4gf02oW
	+W+O9WoiFobiFKl9QfyxUSpw27b3UjN9pU18nSkSIyOJd5O5mNKDw6vg4ugorlwZW2Pi/UXJfBW
	/4WcnbmL/zt+uJGbx6fqVLaKbJ1My1nQcZ9KNXzTKkATRCgGhUIgQsDuSqfY7UL2IIfMRGgUU12
	Km9McfQDJDfghk/NJ8dBp3JMoMVzKlwk8DgbCgC0aDsAMnuFhqy9HcSA7yjQ/4nnP/+3Bp7SbuK
	zJ4HFpkiF/8yIZpqZRF5wClHEzGc6mvUA+LzBDdAQuc/XjCbH3WGiPrTW3Qet+rm5qaLsuRMA3G
	qgzdSXVS1mlWfmOoOpSXtIqO6bDqx7TUmLO0dU0CQpd9DXro97+e/P7P8TUn8nuSzsryvvJ7E/c
	cqOgqDJsewlne1ceNKoNqIHOic/ZSpOE0OLrdQDB/ctPj+uNaCTaNrwymg==
X-Received: by 2002:a17:907:3f83:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c5249062388mr413712366b.6.1796387559964;
        Fri, 04 Dec 2026 04:32:39 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff8f96sm821243a12.27.2026.12.04.04.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:32:39 -0800 (PST)
Date: Fri, 4 Dec 2026 13:32:38 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v3] media: dw2102: Fix null-ptr-deref in i2c transfer
 callbacks
Message-ID: <my33pfs4f2s45g6jkzfgamhrbtcxpxmq42dbi2w4syen3scx3t@mcizcblade6n>
References: <5c9e0753-cd9b-4a67-b31a-c84d01c701db@mail.kernel.org>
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
In-Reply-To: <5c9e0753-cd9b-4a67-b31a-c84d01c701db@mail.kernel.org>

The v3 SU3000 guards check both command lengths before accessing their buffers.
A check using the exact v3 callback code found that the additional dw2104 and
s6x0 changes still send a zero-length userspace read with I2C_M_RD |
I2C_M_DMA_SAFE as a USB write, so this version needs a narrower code change
and a matching commit message.

Required changes:
- Commit message: Change the subject to "media: dvb-usb: reject short SU3000
  control messages" and describe only the SU3000 stream-control and RC-query
  checks. Replace the shortened d2ffc447cabb title in the prose with
  "[media] dw2102: add support for Geniatech SU3000 USB DVB-S2 card". Keep
  the single Fixes: trailer, which already has the correct title.
- Code: Keep the two SU3000 length guards. Remove the edits to the other I2C
  callbacks and the two warning log index changes in
  dw2102_earda_i2c_transfer() from this patch.

Kind Regards,
BART CHRONOWSKI

On Thu, Nov 26, 2026 at 01:52:43PM +0000, syzbot wrote:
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
> Commit d2ffc447cabb ("[media] dw2102: add SU3000 support") specifically
> introduced the SU3000 support and the unvalidated buffer access in
> su3000_i2c_transfer(). In addition, similar missing length checks exist
> across the other transfer callbacks in drivers/media/usb/dvb-usb/dw2102.c
> dating back to their original introductions, while dw2102_i2c_transfer()
> was previously fixed in commit 5ae544d94abc ("media: dw2102: Fix
> null-ptr-deref in dw2102_i2c_transfer()"). Specifically, SU3000_STREAM_CTRL
> requires msg[j].len >= 1 to read msg[j].buf[0]; DW2102_RC_QUERY requires
> msg[].len >= 2 to store the 2-byte query response across all callbacks;
> DW2102_VOLTAGE_CTRL requires msg[].len >= 1 in dw2102_serit_i2c_transfer,
> dw2102_earda_i2c_transfer, and dw2104_i2c_transfer to read msg[].buf[0],
> but requires msg[j].len >= 2 in s6x0_i2c_transfer to read msg[j].buf[1];
> DW2102_LED_CTRL requires msg[j].len >= 1 in s6x0_i2c_transfer to read
> msg[j].buf[0]; and default firmware write paths in dw2104_i2c_transfer and
> s6x0_i2c_transfer require msg[j].len >= 1 to inspect msg[j].buf[0].
> Additionally, dw2102_earda_i2c_transfer() suffered from an out-of-bounds
> read when num == 1 by reading msg[1].len outside the message array in
> warning logs when validating the transfer buffer size.
> 
> Fix these issues by validating msg[].len against each command's minimum
> required size before indexing into or copying to msg[].buf across all
> dw2102 I2C transfer callbacks (returning -EOPNOTSUPP on failure, or
> guarding the firmware write check with msg[j].len >= 1 in
> dw2104_i2c_transfer and s6x0_i2c_transfer so zero-length writes fall
> through to the generic write path), and correct the out-of-bounds read in
> dw2102_earda_i2c_transfer() by referencing msg[0].len.
> 
> Fixes: d2ffc447cabb ("[media] dw2102: add support for Geniatech SU3000 USB DVB-S2 card")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+d99f3a288cc7d8ef60fb@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=d99f3a288cc7d8ef60fb
> Link: https://syzkaller.appspot.com/ai_job?id=562fa217-697d-40d1-9159-4daa0bcecc54
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> To: "Igor M. Liplianin" <liplianin@me.by>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> v3:
> - Guarded firmware write checks in dw2104_i2c_transfer() and s6x0_i2c_transfer() with msg[j].len >= 1 instead of returning -EOPNOTSUPP so zero-length messages fall through to the generic write path.
> - Removed the duplicate Fixes tag from the commit description body.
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
> index 4fecf2f96..9c94b94f7 100644
> --- a/drivers/media/usb/dvb-usb/dw2102.c
> +++ b/drivers/media/usb/dvb-usb/dw2102.c
> @@ -265,12 +265,20 @@ static int dw2102_serit_i2c_transfer(struct i2c_adapter *adap,
>  				     msg[0].len + 2, DW210X_WRITE_MSG);
>  			break;
>  		case(DW2102_RC_QUERY):
> +			if (msg[0].len < 2) {
> +				num = -EOPNOTSUPP;
> +				break;
> +			}
>  			dw210x_op_rw(d->udev, 0xb8, 0, 0,
>  				     buf6, 2, DW210X_READ_MSG);
>  			msg[0].buf[0] = buf6[0];
>  			msg[0].buf[1] = buf6[1];
>  			break;
>  		case(DW2102_VOLTAGE_CTRL):
> +			if (msg[0].len < 1) {
> +				num = -EOPNOTSUPP;
> +				break;
> +			}
>  			buf6[0] = 0x30;
>  			buf6[1] = msg[0].buf[0];
>  			dw210x_op_rw(d->udev, 0xb2, 0, 0,
> @@ -334,7 +342,7 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
>  
>  			if (2 + msg[0].len > sizeof(obuf)) {
>  				warn("i2c wr: len=%d is too big!\n",
> -				     msg[1].len);
> +				     msg[0].len);
>  				ret = -EOPNOTSUPP;
>  				goto unlock;
>  			}
> @@ -352,7 +360,7 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
>  
>  			if (2 + msg[0].len > sizeof(obuf)) {
>  				warn("i2c wr: len=%d is too big!\n",
> -				     msg[1].len);
> +				     msg[0].len);
>  				ret = -EOPNOTSUPP;
>  				goto unlock;
>  			}
> @@ -367,6 +375,10 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
>  		case(DW2102_RC_QUERY): {
>  			u8 ibuf[2];
>  
> +			if (msg[0].len < 2) {
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
> +			}
>  			dw210x_op_rw(d->udev, 0xb8, 0, 0,
>  				     ibuf, 2, DW210X_READ_MSG);
>  			memcpy(msg[0].buf, ibuf, 2);
> @@ -375,6 +387,10 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
>  		case(DW2102_VOLTAGE_CTRL): {
>  			u8 obuf[2];
>  
> +			if (msg[0].len < 1) {
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
> +			}
>  			obuf[0] = 0x30;
>  			obuf[1] = msg[0].buf[0];
>  			dw210x_op_rw(d->udev, 0xb2, 0, 0,
> @@ -407,6 +423,10 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
>  		case(DW2102_RC_QUERY): {
>  			u8 ibuf[2];
>  
> +			if (msg[j].len < 2) {
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
> +			}
>  			dw210x_op_rw(d->udev, 0xb8, 0, 0,
>  				     ibuf, 2, DW210X_READ_MSG);
>  			memcpy(msg[j].buf, ibuf, 2);
> @@ -415,6 +435,10 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
>  		case(DW2102_VOLTAGE_CTRL): {
>  			u8 obuf[2];
>  
> +			if (msg[j].len < 1) {
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
> +			}
>  			obuf[0] = 0x30;
>  			obuf[1] = msg[j].buf[0];
>  			dw210x_op_rw(d->udev, 0xb2, 0, 0,
> @@ -444,8 +468,9 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
>  					     DW210X_READ_MSG);
>  				memcpy(msg[j].buf, ibuf + 2, msg[j].len);
>  				mdelay(10);
> -			} else if (((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) ||
> -				   ((msg[j].buf[0] == 0xf7) && (msg[j].addr == 0x55))) {
> +			} else if (msg[j].len >= 1 &&
> +				   (((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) ||
> +				    ((msg[j].buf[0] == 0xf7) && (msg[j].addr == 0x55)))) {
>  				/* write firmware */
>  				u8 obuf[19];
>  
> @@ -557,6 +582,10 @@ static int dw3101_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
>  		case(DW2102_RC_QUERY): {
>  			u8 ibuf[2];
>  
> +			if (msg[0].len < 2) {
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
> +			}
>  			dw210x_op_rw(d->udev, 0xb8, 0, 0,
>  				     ibuf, 2, DW210X_READ_MSG);
>  			memcpy(msg[0].buf, ibuf, 2);
> @@ -597,6 +626,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
>  		case (DW2102_RC_QUERY): {
>  			u8 ibuf[5];
>  
> +			if (msg[j].len < 2) {
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
> +			}
>  			dw210x_op_rw(d->udev, 0xb8, 0, 0,
>  				     ibuf, 5, DW210X_READ_MSG);
>  			memcpy(msg[j].buf, ibuf + 3, 2);
> @@ -605,6 +638,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
>  		case (DW2102_VOLTAGE_CTRL): {
>  			u8 obuf[2];
>  
> +			if (msg[j].len < 2) {
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
> +			}
>  			obuf[0] = 1;
>  			obuf[1] = msg[j].buf[1];/* off-on */
>  			dw210x_op_rw(d->udev, 0x8a, 0, 0,
> @@ -618,6 +655,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
>  		case (DW2102_LED_CTRL): {
>  			u8 obuf[2];
>  
> +			if (msg[j].len < 1) {
> +				ret = -EOPNOTSUPP;
> +				goto unlock;
> +			}
>  			obuf[0] = 5;
>  			obuf[1] = msg[j].buf[0];
>  			dw210x_op_rw(d->udev, 0x8a, 0, 0,
> @@ -647,7 +688,8 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
>  						DW210X_READ_MSG);
>  				memcpy(msg[j].buf, ibuf, msg[j].len);
>  				break;
> -			} else if ((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) {
> +			} else if (msg[j].len >= 1 &&
> +				   (msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) {
>  				/* write firmware */
>  				u8 obuf[19];
>  
> @@ -737,6 +779,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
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
> @@ -745,6 +791,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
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
