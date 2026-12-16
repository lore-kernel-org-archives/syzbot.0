Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444263;
	b=aNvoUO9+TmOiCcR7xueD5lfFw3NcPZ3nZDctCLslqotrOAxL0poR60l/8jc9Vc3qXFbX
	 ePeRafI/Jqgqd0R5PzRCw2xSHrXz7RRwNNouYr4oqXWgI51nA9+zqM0y/gQ833WR8zUIb
	 FSW/EFx6oOAnsjTpTINdUhto4Ct4uxD344Ag773SbVer+9Z28IU9ILsTOUyXKtPfkrGYt
	 ER4jOeMtVasIGqOi3ShQSm0jIOK7+Fa4f+D8L+TNgfLkhN6W+tpdbAm3JYCT8QYGiMreJ
	 NcWE0kVvUJRAUx8VKjUvsxlbtRSkGJjlVy+Pasmw8jc9xoT91zJ3mjZ+tBtia7wN+MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444263;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G8LYmUSJcJFsRA4mseYE5z50Qcf/VgfNQzxSkkZkvYI=;
	b=A90Px3wasuY6E7PMZuEPs5UyZ8+p4mh+r87z3+Q9hVzknu5xzFlFPEhz9+dBG3DVhLGF
	 pKoPATe3hiY76JwxqoeQnOVLPd66Ky0SDiom+NX9vTZmM+z8xHVrohtIio7f6hjEVcktK
	 d3eylnkPx7t1P0QS6Ee1VjkE1JcnIBDzAMVgrQ+xZ88/X0HgZP90K44YZJR9wXP68N8Jp
	 RYw08IaQVwJLGik/Vm+US0Q3DfyU44xSmVrDABNw63/WY74F+oulsxfCC599JDw2OmLsW
	 YrxRWGdaIpc3EcgB54spuAAsSAwZzRqOvogB9NFXv0vFVE2TWYas5IVTFctQuTBKy5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPduUgvZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C419B606A6AA
	for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 18:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPduUgvZ
Received: by smtp.kernel.org (Postfix)
	id 6C0D91F01562; Wed, 16 Dec 2026 18:04:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797444263;
	b=wJTE87GRZkLrMBvwt1pWr4GdEMiguxUz8HQUgIApG3DTWOKLfXd+eUAULQZshQfEIBPr
	 uPlC7vdDihhKJXqnMEyjALYTLQuZrxofL2HWs9arPqS3VcReZMx6ckNkFLxOj0aZUJCL/
	 zsOKHH55mh/Fnrgrrge7RFZeD6Xe8lVSK7zCLFpDRn74dV7jm2ArSe+ZcdpUuyDlW1VN3
	 6ZDgldxKRZJ8T034f7U7OHnAfHTBHth76JMK16FMMtRuCJWVWOxuFZI4SPHAL5/VfT88x
	 zu1zLLAUuWKLHEVy2dZgozF1ybiJVQVgsPSzYfsaTdVvii+7dVk8UjS0PuzrgS9i1vA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797444263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=G8LYmUSJcJFsRA4mseYE5z50Qcf/VgfNQzxSkkZkvYI=;
	b=kENM3wl44RQqvM9W7YJYMX9Tri92Z+0IEwUDKhErwaATiC9GLmNFlc+leuy8+KCo8mcV
	 qou9jbroDnm8i/vU3errIJrfFVReCFyoY/cj9ewWcshXGz26xX43fwL7PQNejv107757Z
	 S/EAlVJ+ZaJVfipbu0sNXA+X0kIJP5xyp2nLBjh2+PbcmtZs2YGgg4eXmSD0BJCJI1t00
	 2O8rTI2gQxqKsGek0mZsXIgSkBoBPHwIMP3UI58p+lNkcGIgbKRELj896wJi4is0fKZp4
	 uCnhNvreMUJ1kyy8Qn8XQowWw5Zz592vHXbZjs91fTUegu6343h3k9mVDYLVy6ZueTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPduUgvZ;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EBB51F00936
	for <syzbot@kernel.org>; Wed, 16 Dec 2026 18:04:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPduUgvZ
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0EBB51F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so3233247a12.3
        for <syzbot@kernel.org>; Wed, 16 Dec 2026 10:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444260; x=1798049060; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G8LYmUSJcJFsRA4mseYE5z50Qcf/VgfNQzxSkkZkvYI=;
        b=zPduUgvZXbnMmHtp5+kNGwiw250EosOuaEk9CS3bjBAs4hQ9F9X79RZ8unGSJw2sOU
         oh8YaGVNW0QZ3M27VcTnfTrb5yq0Xb8g1nhwHTgSM/RXmG/ox8frc7JvSLm2K0TsxbRS
         PHqF4uLqZIWIyAf+ttCDl3PFclEG9h97HMEoQTDmtmjoHW1wEPd/cQ8DEHWaFJcpDcrz
         s2CpSr96kQCnrTw8uH3xNn9lDcKSP2biE6HPOklG/2ghiohQTMhDe7YFAekNOvGflmUc
         R1H7YzZANvpONCrithpbmf8eXysTT71hqSvYJP76jKPR96rHcz6T+xjzK0NcFv2C4JhV
         Kj8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444260; x=1798049060;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G8LYmUSJcJFsRA4mseYE5z50Qcf/VgfNQzxSkkZkvYI=;
        b=Qf8MKa32hqHaEGvGxt2EF+E+zSP/b8Lahy4tL3J8Slbt8iEY6dvJ8Rw6aUGs5sV1H6
         YLTMp4sbTWPPoUeNiZSd4pwYb2BdJV4XUHeL7GVVoJpki6AU9fmm/eR1+DU8VxAm3CGq
         Me7hUp1VOhgKqE6+zBaf5wg2XCX5ultYo12rIBbPfwxXbDsAJssOT2NEaLjwaH3yyeCE
         WkBcGlyNp+g4YCk0pN3PgtjMLpTIarNZ3GJ1Hz01hbO04hLQBa7N6AtJHlvMNUjDnUcD
         8dy2pRZ+s2vuRJV/3Mj0i3QMcRcwWXFdGT2YOrtQTcnaMi2a9xsd35t98PXMY2XFrjlU
         P16Q==
X-Gm-Message-State: AB4q+uHie3CdO98Dt2NQYTIYtRxcQvg+COl2Y+SSp16CErET5kHv2oD2
	MgbPzjyAt3AB4XmRxWrY6oidgJRKB58AYrKAv0168bhA1Gl8zNGnrSrSpJdq3DmV
X-Gm-Gg: AZFdTZfUHDUqWbRcR6NUVuTaGi+iQP2GxiU4s11pK/czXN8c5Y6P+/o7Ls2hZ0Ph8AY
	Kz95FAG8wdFzYHSmqqjsMeXTRUbiJmon5nuH28EIcOlyizb6SpVHmqBznON//ubYKdGlqz+U0Js
	ZBI97MjP73vAMUacm7U6hXzjccBXWIEHpZaMektnCoJJJ0dZw5VpDniR19R9Biq4Z3w70ugR7Iq
	dXZhvxQMAgg6V5jnJ7sEk8KD3YfTQOP4zkzrnxoZmmlIXBNOBpvIt9f9LGja5w4wdBb8eJM45iT
	1cz4qr8sIY7+FSdruMfjScbKAEox2DzrGOL6si0unpfJEOtY9bc2ha2aQB1A+2NJmZdvsqzZ+M9
	rri+leO8l6Gb3cVT3bObFKO+zMCQNVX5maj4rLsLQfpF4PFuiplh047Og8YgyjKaQaLm/hBtR65
	MFwZBgGBvP0loYZ/OTpxjHsOGZQbZ4SImVZzNuRaqBy0i9OJNZWTQUMgULDM2F3UeEB16H+Dx5/
	ly+3FRrx9pUfF28ofej7LwBkocm1MmORzY49uQxRNnk9X/qNZXzuwTWJe2gd0gY1tN7OIExPNy8
	F9/NeGPjKskDv6nus1l5n/KoMcsniePlZJVnp5T8nbpP1JXYHGRzNi7yuRTf1eEhOJusovkbyKn
	ph8XV
X-Received: by 2002:a05:6402:1cc9:b0:6c9:dae:6e58 with SMTP id 4fb4d7f45d1cf-6c961cb1bfcmr2153634a12.23.1797444260153;
        Wed, 16 Dec 2026 10:04:20 -0800 (PST)
Received: from localhost ([188.146.170.161])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b284bdsm1980302a12.18.2026.12.16.10.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:04:19 -0800 (PST)
Date: Wed, 16 Dec 2026 19:04:18 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v7] media: az6007: Fix I2C bounds checks and mutex
 reinitialization
Message-ID: <r2z57yje6v5rvyj2fww4ranypafveeuavl6c4wz6eolpmdzz7s@pzmlsslk2ogl>
References: <85d8a174-8f4f-4ed1-9907-8f45a0435719@mail.kernel.org>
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
In-Reply-To: <85d8a174-8f4f-4ed1-9907-8f45a0435719@mail.kernel.org>

Version 7 gets the mutex lifetime mechanism right, but the patch still needs
code changes. The remaining az6007_i2c_xfer() hunks address a separate bounds
and short-reply defect and must move to a separate patch.

Required changes:

Code: Keep the state->mutex initialization in az6007_probe(), keep
.probe = az6007_probe for both property tables, and keep the removal of
mutex_init() from az6007_power_ctrl(). Remove every remaining
az6007_i2c_xfer() change from this commit, including the empty and oversized
read checks, full USB reply checks, and early 64-byte write rejection.
Commit message: Describe only the mutex lifetime defect and the probe-time
fix. Put any bounds or short-reply hardening in a separate patch with its own
protocol reasoning and introducing history.
Metadata: Keep the existing Fixes tag with the mutex-only patch. Any later
bounds or short-reply patch needs its own introducing-history analysis.
Kind Regards,
BART CHRONOWSKI

On Wed, Dec 09, 2026 at 04:44:35PM +0000, syzbot wrote:
> In az6007_i2c_xfer(), missing length and return-value checks when accessing
> st->data (an unsigned char[4096] buffer) can trigger UBSAN:
> array-index-out-of-bounds when accessing st->data[j + 5] with index 4096.
> In the combined write-read and read-only paths, length (which includes 6
> header bytes) is not checked against sizeof(st->data), a zero-length read
> in the write-read path is not rejected, and __az6007_read() is either
> unchecked or only checked for ret >= len instead of ret >= 5 + len. In the
> write-only path, length is also not checked against 64 bytes before copying
> into st->data.
> 
> Fix az6007_i2c_xfer() by returning -EIO when msgs[i + 1].len < 1 in the
> write-read path, returning -EOPNOTSUPP when length > sizeof(st->data) in
> both read paths or when length > 64 in the write path, and requiring ret >=
> 5 + len after __az6007_read() before copying from st->data[j + 5]
> (returning -EIO otherwise).
> 
> A DEBUG_LOCKS_WARN_ON() warning can occur in the mutex lock acquisition
> path (__mutex_lock() / __mutex_lock_common() / __mutex_remove_waiter()) due
> to corruption of the mutex wait list. A historical trace captured
> mutex_init() resetting this mutex's live waiter list before the list_del
> warning in the lock path: mutex_init(&state->mutex) was called inside
> az6007_power_ctrl() whenever !state->warm. If the initial power-on command
> fails, state->warm remains false, leaving state->mutex subject to
> reinitialization on subsequent invocations of az6007_power_ctrl() while the
> device is active. If another thread holds state->mutex during
> az6007_i2c_xfer() and one or more I2C threads are queued on its wait list,
> a concurrent az6007_power_ctrl() call executes mutex_init(&state->mutex),
> replacing the live I2C waiter list with an empty list and clearing the lock
> owner. When a queued waiter subsequently tries to remove itself in
> __mutex_remove_waiter() on the __mutex_lock() / __mutex_lock_common() path,
> its list pointers no longer match the reinitialized mutex wait list,
> triggering the wait-list corruption warning in the mutex lock path.
> 
> Fix this by removing mutex_init(&state->mutex) from az6007_power_ctrl() and
> moving it into a newly introduced probe callback (az6007_probe) wired to
> az6007_props and az6007_cablestar_hdci_props so state->mutex is initialized
> once upon device probing.
> 
> Fixes: a2c35d346d9e ("[media] az6007: Protect read/write calls with a mutex")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+0192952caa411a3be209@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0192952caa411a3be209
> Link: https://syzkaller.appspot.com/ai_job?id=c7dd333f-0ce3-40f6-85d5-930b7454b3a4
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> v7:
> - Dropped the change moving the blen > 64 check before debug output in
> __az6007_write().
> 
> v6:
> - Removed error-log rate-limiting infrastructure and dev_* logging
> conversions, leaving az6007_probe() to only initialize state->mutex.
> - Narrowed the commit subject and description to focus solely on the mutex
> lifetime fix and noted the historical trace of mutex_init() resetting the
> live waiter list before the list_del warning.
> https://lore.kernel.org/all/2fd6f04f-1ab5-420b-9e52-2112330e14d8@mail.kernel.org/T/
> 
> v5:
> - Extended per-error rate-limiting to __az6007_read() and __az6007_write() using dev_warn()/dev_err(), passing struct dvb_usb_device * instead of struct usb_device *.
> - Generalized the rate-limiter into struct az6007_err_rl (16 slots with explicit used tracking and fallback state) protected by state->err_rl_lock, initialized in az6007_probe().
> - Updated commit description to place the mutex wait-list corruption in the lock acquisition path and note when suppressed error counts are printed.
> https://lore.kernel.org/all/64766062-48c3-4eef-b90b-1f507657bea4@mail.kernel.org/T/
> 
> v4:
> - Replaced pr_info_ratelimited() with per-error dev_info() ratelimiting and message suppression reporting in az6007_i2c_xfer().
> - Initialized per-error ratelimit structures in az6007_probe().
> - Updated description to state that the crash report does not identify the specific store that damaged the mutex wait list.
> - Kept the mutex wait-list corruption warning clearly separate from the oversized-read UBSAN report, noting the failed-power mutex reset as a separate targeted observation.
> https://lore.kernel.org/all/3358bfbf-b3f2-4d79-ba21-7f6cc50adb62@mail.kernel.org/T/
> 
> v3:
> - Use pr_info_ratelimited() instead of pr_info() for transfer error logging in az6007_i2c_xfer().
> - Reorder the commit description to lead with the mutex wait-list corruption warning and keep the oversized buffer access issue distinct.
> - Describe the failed-power reset with a queued I2C waiter as observed on the base commit.
> - Clarify in the description that short USB replies now return -EIO and writes over 64 bytes fail before copying into the bounce buffer.
> https://lore.kernel.org/all/391e1e11-54c8-4c10-ad15-7ea3659ec388@mail.kernel.org/T/
> 
> v2:
> - Require ret >= 5 + len instead of ret >= len in read paths before copying from st->data.
> - Limit write transfers to 64 bytes instead of sizeof(st->data).
> - Clarify in commit description that the crash report indicates mutex wait list corruption, distinct from the out-of-bounds read buffer issue, and that the failed-power mutex reset was observed on the base commit.
> https://lore.kernel.org/all/baa09ccd-e29d-4434-bfd6-cebf6a9b8413@mail.kernel.org/T/
> 
> v1:
> https://lore.kernel.org/all/98467e25-6e27-41d8-94d9-5367714ce9b0@mail.kernel.org/T/
> ---
> diff --git a/drivers/media/usb/dvb-usb-v2/az6007.c b/drivers/media/usb/dvb-usb-v2/az6007.c
> index 65ef045b7..9e1101830 100644
> --- a/drivers/media/usb/dvb-usb-v2/az6007.c
> +++ b/drivers/media/usb/dvb-usb-v2/az6007.c
> @@ -694,8 +694,6 @@ static int az6007_power_ctrl(struct dvb_usb_device *d, int onoff)
>  	pr_debug("%s()\n", __func__);
>  
>  	if (!state->warm) {
> -		mutex_init(&state->mutex);
> -
>  		ret = az6007_write(d, AZ6007_POWER, 0, 2, NULL, 0);
>  		if (ret < 0)
>  			return ret;
> @@ -770,14 +768,22 @@ static int az6007_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[],
>  			if (az6007_xfer_debug)
>  				printk(KERN_DEBUG "az6007: I2C W/R addr=0x%x len=%d/%d\n",
>  				       addr, msgs[i].len, msgs[i + 1].len);
> +			if (msgs[i + 1].len < 1) {
> +				ret = -EIO;
> +				goto err;
> +			}
>  			req = AZ6007_I2C_RD;
>  			index = msgs[i].buf[0];
>  			value = addr | (1 << 8);
>  			length = 6 + msgs[i + 1].len;
>  			len = msgs[i + 1].len;
> +			if (length > sizeof(st->data)) {
> +				ret = -EOPNOTSUPP;
> +				goto err;
> +			}
>  			ret = __az6007_read(d->udev, req, value, index,
>  					    st->data, length);
> -			if (ret >= len) {
> +			if (ret >= 5 + len) {
>  				for (j = 0; j < len; j++)
>  					msgs[i + 1].buf[j] = st->data[j + 5];
>  			} else
> @@ -797,6 +803,10 @@ static int az6007_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[],
>  			value = addr | (1 << 8);
>  			length = msgs[i].len - 1;
>  			len = msgs[i].len - 1;
> +			if (length > 64) {
> +				ret = -EOPNOTSUPP;
> +				goto err;
> +			}
>  			for (j = 0; j < len; j++)
>  				st->data[j] = msgs[i].buf[j + 1];
>  			ret =  __az6007_write(d->udev, req, value, index,
> @@ -815,10 +825,18 @@ static int az6007_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[],
>  			value = addr;
>  			length = msgs[i].len + 6;
>  			len = msgs[i].len;
> +			if (length > sizeof(st->data)) {
> +				ret = -EOPNOTSUPP;
> +				goto err;
> +			}
>  			ret = __az6007_read(d->udev, req, value, index,
>  					    st->data, length);
> -			for (j = 0; j < len; j++)
> -				msgs[i].buf[j] = st->data[j + 5];
> +			if (ret >= 5 + len) {
> +				for (j = 0; j < len; j++)
> +					msgs[i].buf[j] = st->data[j + 5];
> +			} else {
> +				ret = -EIO;
> +			}
>  		}
>  		if (ret < 0)
>  			goto err;
> @@ -889,6 +907,15 @@ static int az6007_download_firmware(struct dvb_usb_device *d,
>  	return cypress_load_firmware(d->udev, fw, CYPRESS_FX2);
>  }
>  
> +static int az6007_probe(struct dvb_usb_device *d)
> +{
> +	struct az6007_device_state *state = d_to_priv(d);
> +
> +	mutex_init(&state->mutex);
> +
> +	return 0;
> +}
> +
>  /* DVB USB Driver stuff */
>  static struct dvb_usb_device_properties az6007_props = {
>  	.driver_name         = KBUILD_MODNAME,
> @@ -897,6 +924,7 @@ static struct dvb_usb_device_properties az6007_props = {
>  
>  	.adapter_nr          = adapter_nr,
>  	.size_of_priv        = sizeof(struct az6007_device_state),
> +	.probe               = az6007_probe,
>  	.i2c_algo            = &az6007_i2c_algo,
>  	.tuner_attach        = az6007_tuner_attach,
>  	.frontend_attach     = az6007_frontend_attach,
> @@ -919,6 +947,7 @@ static struct dvb_usb_device_properties az6007_cablestar_hdci_props = {
>  
>  	.adapter_nr          = adapter_nr,
>  	.size_of_priv        = sizeof(struct az6007_device_state),
> +	.probe               = az6007_probe,
>  	.i2c_algo            = &az6007_i2c_algo,
>  	.tuner_attach        = az6007_tuner_attach,
>  	.frontend_attach     = az6007_cablestar_hdci_frontend_attach,
> 
> 
> base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
> -- 
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).
> 
> See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
