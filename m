Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861031;
	b=Apxr0AWL/41i4NJxq9wJYnplDhNGhRy5EUmEkqCHjT/eiM38a4XPlwTzP8O+wdJE2piI
	 84PCWhfGu0KVOfh/Q5FQr20D8ePb60OVBE1lO+mu2f/q0awhRKmkoBzOTxDrRmSs6M1dJ
	 C1CzRul8MnwRT5dzrpt+0jNDOESYXSRe0zkw3xgp9OVX8OMPgjIdw7LprIW9/Y1LgHspk
	 3ls7gfHPIM2qMlDCZjfGGBsvrlCobTAiMA/GXY8pnf/XMNcb2eZs1Ygo4NIEk3RvkwMdF
	 EpZfnhKfOPF9ZNQMjZ8g7rRWRcOjLRzceJ2YYIToFNuGWTow31Fv3eW8jWBJeM2iv7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oB3725tquf8te4tWU0jAn83vRkFv0fdHc0bTnt/+Njw=;
	b=ZC9OR/HufKlRciHhwNTCiKlaOd0Tit+1nIlyO5z5f4CT3XnxqTjvofpBD1/FBF5vGtXj
	 Wj0U3Qoa75AomVtNE3gh3JdOswVyYdhUOcwMTxRrD0Xq8Mnoox2wpz7dMq6UAYb40EG1m
	 1scCEvdxNqq/Twv/Xq8gb4Eb8ozKnR0FFPbc5JyURywQ9IHlblDeIdmVDCEIfR/VtxP5t
	 O35alLVuvrk+4Pg9+oYY8gbpCnBIJmxz7tUpF1uaS7oCQPE0jtHgRv5ib2JcpqG+fDIr6
	 BG4wx4aj8AeySDnax4QYO3bcm0gN88Uhx/hjHq3rfYHikgRkzBIL6hHYsRpkIxN+OxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgJuWeLI;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B07606A333
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 13:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B07606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgJuWeLI
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5690bc00e9so735279066b.3
        for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 05:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861029; x=1798465829; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oB3725tquf8te4tWU0jAn83vRkFv0fdHc0bTnt/+Njw=;
        b=CgJuWeLIGN2x4Dxd2XPcDn+Ahy5ChBMZSIkAqPZsPY5Ir48pGQJs67JoV83lOl2JNc
         MkxO5wuWcQkfoMBWSuzB2k6+LMEegX6rpb4XmatEKlKxm5Dzz+IOyzeruoFfI2P/BnlV
         uwf/fRXarbpRa9XDmWtl/CZ0nDIg3VUlk1O7A0ICA8P2nBhZkLNUnXk3FDNRWOjTwhUO
         Z+t2E7YN7n6rt06fqkxFNt1WIgeeF/8wXxTeaQncmxwaM7vt/88RKLTQEsgkeOPDhINb
         JJP25BgLasRks/VeF/J24ivQqb1DajWfUQ/w4OdiwhE9J1UXpHPzv5Fu4Eh7GdQtROIY
         UGpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861029; x=1798465829;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oB3725tquf8te4tWU0jAn83vRkFv0fdHc0bTnt/+Njw=;
        b=1OJ641DtOgakoikKLNUj7SEOCg2bu19+4zcRmclY7VPTfznEf13y+A1hiym50tUf9P
         YHfBMx/3YRSbLO/pLPsHVQkMrjULY0mqIZmo3qxySGus6tICAGi9KHrgYDcsWBZhWpQX
         4KLv3/gSp1eeqjT5hYSiKsepLgivgz4Vx2TGxmt7j+pxcYTdTY/T/Yfb+GiaplPLUjbm
         Ap2wcXUc0SDZ3YZVCNCXea7//mgpP4h23X6Sdih6neKo5Dy+UFcwCU2IwweSGrNrWLgl
         nFGZai4SMDkIfNhquobvuIEZCgbKSjoze00jaTPmi8K6bzlhvGTY8YAYvB7NepXsp2Qx
         gFSQ==
X-Forwarded-Encrypted: i=1; AL+hErFX69afKNiuYZqw3jAf0MqAPN6RtppEhEJYo4KYE7ZzdKwM0SbwFi3BrGshl5q0Oifd09DmAN8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHt5IyhbF9zNeZZCy8BNmdmabkt9F9+nqaa70AorWdQLEKENdVX
	Qlh+5B+5xcilTtc9JKIAJ/mZv9HSquEDfEgCQ6R6mi3W5JghK4Mnljge+0snUQ==
X-Gm-Gg: AZFdTZcV3p5Uv9hUhlOXxsGZJCdFJ1Ld9G/lpzUm25N2nsvtGS26xYZ1DGXgdj6j6tS
	EiQltDEFkP/TYqa+76pmkL/X75Wqhox2XuLw+9+BGOcdKWiCeYmaw4dnRjnWasM8Ek5ZU9lU/wj
	H3S7qqjHZC8bPDQcMAgVCngiFRNLN5f6THIxwUY9yseV8vfYqZR5vsQEmeBFOeZy/cKsMsHBizc
	9t5bIf87DkFOYByIPXD1YVSknr6ynKAK3thFIB5zOQFcaNh5gCssRw+hpKiaDxyiLkSAYHFpZrw
	URFuehWPD/7JDQ5ZDZzAixH9SnbL7CJ6NDutJuMVBU/UVp6TpWm5Lm6K+0d9sNzvF40Q33pG2Bb
	/p4FbP5CAtQ+SaPwYq9oJdv51nRB2pPy1MMKZ3jp2Tw+YETEV34tluHbHKoCkEiZRkohxlrFHJr
	nS4XiXnycD3Icml4CIPnanT1QXRPjYA5eV8RZYd7y1fzdSyk4B9szPO9UyPJNaW0lNB+Ebx1Uh6
	Hr7ykL+K5vt4QVn2EuShH3jpmi580lPULFpYmaPIPavemxgKbKCHUiebVZca/QudKbunp3CWCUT
	7Tr66vNMUgAZbKVfYpSQcVHUM+38XKoU105UisTKQNxEn8rhSvRRdcyUT4Ub9QzMws79x6gCU/i
	C35tdEECimKP4ChsyHy+7dTaDHA==
X-Received: by 2002:a17:907:2da2:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c599c683901mr409032366b.14.1797861028395;
        Mon, 21 Dec 2026 05:50:28 -0800 (PST)
Received: from localhost ([188.146.170.172])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ebeasm170121866b.78.2026.12.21.05.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:27 -0800 (PST)
Date: Mon, 21 Dec 2026 14:50:27 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v12] media: az6007: Fix mutex lifetime and validate
 I2C transfers
Message-ID: <m5gc3tbniywvr7re6nokbztznoptvd3mmjuzwxpchg4otszs4l@73xo4ahunw7i>
References: <78c562b9-80ef-413b-bbcd-2ecc39f739c7@mail.kernel.org>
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
In-Reply-To: <78c562b9-80ef-413b-bbcd-2ecc39f739c7@mail.kernel.org>

Set fixes tag to 
"Fixes: a2c35d346d9e ("[media] az6007: Protect read/write calls with a mutex")"
as double commit tag was not done.

Kind Regards,
BART CHRONOWSKI

On Fri, Dec 18, 2026 at 08:00:03PM +0000, syzbot wrote:
> In az6007_power_ctrl(), mutex_init(&state->mutex) is called whenever
> !state->warm. If an earlier power-on attempt fails before state->warm is
> set, retryable power control can re-enter this path while the device is
> active and reinitialize state->mutex, corrupting a live mutex wait list
> when concurrent callers such as az6007_i2c_xfer() are queued on it and
> triggering a DEBUG_LOCKS_WARN_ON() warning in the mutex lock path.
> 
> In addition, az6007_i2c_xfer() does not validate transfer lengths against
> st->data or verify that __az6007_read() returns enough bytes for the 5-byte
> response header and payload. Large transfers can index past the 4096-byte
> st->data buffer, triggering a UBSAN array-index-out-of-bounds error when
> reading st->data[j + 5], and short or zero-length reads can copy
> uninitialized data.
> 
> Remove mutex_init(&state->mutex) from az6007_power_ctrl() and initialize it
> once at probe time in a new az6007_probe() callback wired to az6007_props
> and az6007_cablestar_hdci_props. In az6007_i2c_xfer(), reject joined reads
> with msgs[i + 1].len < 1 with -EIO, reject joined-read and single-read
> transfers exceeding sizeof(st->data) and writes with payload length
> exceeding 64 bytes with -EOPNOTSUPP, and check that __az6007_read() returns
> at least 5 + len bytes in both read paths before reading from st->data,
> returning -EIO otherwise.
> 
> Fixes: caa1a700ed2a ("[media] az6007: Fix it to allow loading it without crash")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+0192952caa411a3be209@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0192952caa411a3be209
> Link: https://syzkaller.appspot.com/ai_job?id=65e470f5-d0b2-4e1e-b273-d008e05ea2b6
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> Cc: <linux-kernel@vger.kernel.org>
> Cc: <stable@vger.kernel.org>
> 
> ---
> v12:
> - Updated commit subject and description to cover both the mutex
> initialization fix and the joined-read, write, and single-read length and
> short-reply checks in az6007_i2c_xfer() (no code changes).
> - Removed the non-standard Assisted-by trailer.
> 
> v11:
> - Updated commit subject and description to cover only the mutex
> initialization fix (the az6007_i2c_xfer() changes from v1 remain in the
> diff)
> https://lore.kernel.org/all/1d0992ee-e940-4cbb-a3af-5a42194b915b@mail.kernel.org/T/
> 
> v10:
> - Updated the commit summary and description to match the full diff,
> covering the az6007_i2c_xfer() length and short-read checks in addition to
> the state->mutex initialization fix.
> - No code changes from the previous version (the az6007_i2c_xfer() hunks
> remain in the patch).
> https://lore.kernel.org/all/78c750f1-5e5a-493b-a63e-b2f0ffeff7b5@mail.kernel.org/T/
> 
> v9:
> - Shortened commit message to focus on the mutex lifetime fix and clarify
> how retryable power control can reinitialize a live mutex wait list.
> https://lore.kernel.org/all/183a658c-97c2-47a5-bda2-1bd2595afe47@mail.kernel.org/T/
> 
> v8:
> - Updated commit subject and description to focus solely on the mutex
> lifetime defect and probe-time initialization fix, removing discussion of
> az6007_i2c_xfer() bounds, length, and short-reply checks.
> https://lore.kernel.org/all/02a99e69-24f2-4c43-9c2a-7f6b04fda5d6@mail.kernel.org/T/
> 
> v7:
> - Dropped the change moving the blen > 64 check before debug output in
> __az6007_write().
> https://lore.kernel.org/all/85d8a174-8f4f-4ed1-9907-8f45a0435719@mail.kernel.org/T/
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
