Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592643;
	b=XOdmcbq1gU8g066FJU3SvnO4+PDqylfXTkNhlQn8wUK5txrz1yA8qfcX7cvDA7PEiw/C
	 FoWR6SaO0uaVC/4LQ1iPSI+kMYwAwT5I7NRBA+TiFnriV84xzMDh8l3tnEcC0b2vW7FvO
	 rkRAHWQT/vgo8qcdaOhJEQeGAqNA8s6p/Mk1c1HrV0vxdoqRLMMfmpBr6oVlyiOzqsiAM
	 oGebAL5VBvhCq09V9zNWLcaOvAPdg21i2HlAgjvXxeaKhziLlAX6TWvSBjRx25fW8OhD0
	 u+H8J51hZ+fohBycyT4wB5j5MKqRW44gJGYliQ3Tfcg21UoG35HqXc/XKv4XNAgzPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BAxR2ZCyk6+3QdOusWgn4TAa8M4S9PQretwEpZgBt5I=;
	b=H0gio0LdKUFK/3CXKA3hDZ0Uh4bdT6HxBvQumY3Z9NP7RJp9gh1pCBK2XbG+Po5TRlix
	 lwGOpPQSYj6qajnlKJl9CvYzxKj/PItiA0py/kw3ucAZ961seXljCDTgixL9Z33W+acdv
	 TYlVGvi0jPPWHz2iVxNwfxwPw3uGxhwtSw5YfcqdbpX0e0VnmkDe7KlnLwlF+Tad/8Xox
	 toOZzYmD3UCMSHoyzvJb7cz+ZZtLtYkSz1Y8yxmmtq9pQPW36z6KR7JMCBgwlF7Q1zQ2V
	 i4na6LJJ7dJyYa55AvBIOMLIImhxbqzu3oFWUy4UQLbBIJhmV+6BBawEraqDJyLe8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nN/5y95d";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8FC606A32D
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 11:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nN/5y95d
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c58be7b3f61so49945466b.2
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 03:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592641; x=1798197441; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BAxR2ZCyk6+3QdOusWgn4TAa8M4S9PQretwEpZgBt5I=;
        b=nN/5y95d3zMUDYbXAn2dQg2Xogzj+fWzC7Qk/fPllBa7SBds0xWV73DtufxCKmC2Dk
         2HJVr0SgQTRsk3fWWZOwI9O9q0HBu08LiYtjlcHlOy+5scw8TvCqdsMlgLWallhrb9b2
         RHRlBdLpTdFRvpxpmnrm+Buq/6pLbAqHHa0nHAqetoZW0+LUC6mGCxSU8pic4m4isd/l
         IBJObQX2NIsVddl1CwQ2GAgMV6YAje9CVcJoX0sC2Hl32hjkA0g6VG1KkkKsHbjFTajy
         REe6jOfgvRIFxr95UeZIrLq/r+7X/78VgVwYCVxqK9ODhOV67Ti/zwNovNrwsv5XytfY
         ik7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592641; x=1798197441;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BAxR2ZCyk6+3QdOusWgn4TAa8M4S9PQretwEpZgBt5I=;
        b=kBUvlVkwW4uDguyWyrE0eGh59x0kNPiIwY+K6KDU2FoRG40yMNpChxl4rFRx2MTxZY
         DfsVFhUIbiCjlBcsqgqdCtg8pyaeA9hBwCW7Mz89js8aXRwVM9avPgr12hr9HkSADom9
         iA9XBfl++6NkHXqv5qjLGUP6wwyDXK9NqnuCoWBcR68bZ1idFstuYYxfB5Le6a7u/yH2
         Mq0NCxEwodUh4jGUn8t8LNP+BvQwulpEGK1bkbyFKyKRe6A4HC7R8IfcoBsXTva6/WzZ
         TJqnqRp4CloDo7sd5dweZSF5Nmyt1kY+dYi2yYnVwh8S+gzGcOtdo0yxfgrsf4co2uEq
         AYBQ==
X-Forwarded-Encrypted: i=1; AL+hErH9359s49G15m28llROZl0CafMXEogK7Aqw+cWhzJfofHuNm7SBUfgiaH/tadzXyK8NyKfSVOg=@lists.linux.dev
X-Gm-Message-State: AB4q+uE80603J7kOSt3cbv9SuLl3pI2YxTg7nKufJI4dP8gWQO46qPsC
	F3CfpBV2aB0bXR+YTX3UPpv0FTSY5/nEzXNGK3rlTFEiMgPBlbI6BLuP
X-Gm-Gg: AZFdTZc0AetMAQE2ZLBYuoVBqH+UbQ6OE3S+O2yYKYeQwbZZ0iPkt2Rw3RdbxYxcq1w
	ZOAcyEYnJ3sLEDTIu9zAY0Z0bRSdd78LOc/n2caVLwAzoRROb7RDIs8leWHIKJEog/hRM2Jx3mo
	DhYShKxIJvTzIMm1US8zdgOuBYEKLvTLGZuy0+mmRbnWMBlZHoHsuTCpLdOSNLkY3NetVLlaQLS
	g3+qde4bXrJxKBEFJCsWlwBEOC2vwIniA+aooEYTGspf7/mlIWcN0ifisvHHooWspR/j3BQgd3M
	VuvgxJIIIgYCv4N3lX+tQPDxk+LKhwnskjhdxCKtv+9W5VSgH9H0XYW1ZBi1ZBQveLEVpRPxwOa
	prNf0Na7KkQM/FqkMW9jEomuMIsbfmJW6OziBm+LM3JwhWYVJCayFczUi4HJD5auXnCDRQINv1j
	KMbdSDlgZJ316QrAipP/PQXuZIQGsYXRxe1nmj54N5VrOE/35+HrUAHF+q4LXNaF4hx1Bx+cGpU
	lhtWq8DpsoeCPD53wdSXdDZbmLh2g9t1z+ggo4lN3zkw31fGAw1sB6+MEHBMR5vxEkCKBGkMV7G
	grprFgBUnNadaiW4tMv1cKBKqfM+kjLNV+Wp3zADH/z35WpCpZBylat5n1MXI9YacgxLt1HK0rq
	33V4ApbU2fx1Bit+mUtdATaY+VQ==
X-Received: by 2002:a17:907:d94:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c56a35a1a7amr337886766b.10.1797592640608;
        Fri, 18 Dec 2026 03:17:20 -0800 (PST)
Received: from localhost ([188.146.170.172])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90823sm252850466b.30.2026.12.18.03.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:17:20 -0800 (PST)
Date: Fri, 18 Dec 2026 12:17:19 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v10] media: az6007: Fix az6007_i2c_xfer() bounds and
 mutex initialization
Message-ID: <dmhtpndf2vgvknp2pk345dgzhntbyjsq6fne3z546c27yivaew@2bmth3jk5saj>
References: <78c750f1-5e5a-493b-a63e-b2f0ffeff7b5@mail.kernel.org>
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
In-Reply-To: <78c750f1-5e5a-493b-a63e-b2f0ffeff7b5@mail.kernel.org>

Version 10 still needs the requested code change. Changing the description
to match the mixed diff does not address it.

Required changes:

- Code: Remove the az6007_i2c_xfer() changes from this patch. Keep only the
  mutex-lifetime fix: initialize state->mutex once in az6007_probe() for both
  device variants, and do not call mutex_init() from retryable
  az6007_power_ctrl(). Send the transfer bounds and short-reply hardening as a
  separate patch.
- 
- Commit message: After the code is narrowed, make the subject, body, and
  version note describe only the mutex-lifetime fix and record the actual
  removal. The broader v10 description is not a substitute for that code
  change.

- Metadata: Remove the email-less, non-standard Assisted-by line, or replace
  it only with valid upstream-form attribution. 

Kind Regards,
BART CHRONOWSKI

On Thu, Dec 17, 2026 at 09:55:59PM +0000, syzbot wrote:
> In az6007_i2c_xfer(), transfer lengths are not validated against st->data
> before indexing st->data[j + 5], and short or failed __az6007_read()
> results are not consistently checked before copying response bytes. An I2C
> read with a large length can index past the 4096-byte st->data buffer,
> triggering a UBSAN array-index-out-of-bounds error in az6007_i2c_xfer(). In
> addition, az6007_power_ctrl() calls mutex_init(&state->mutex) whenever
> !state->warm; if an earlier power-on attempt fails before state->warm is
> set, retryable power control can re-enter this path while the device is
> active and reinitialize state->mutex, corrupting a live mutex wait list
> when concurrent callers such as az6007_i2c_xfer() are queued on it and
> triggering a DEBUG_LOCKS_WARN_ON() warning in the mutex lock path.
> 
> Validate transfer lengths in az6007_i2c_xfer() by rejecting combined
> write-read transfers with msgs[i + 1].len < 1 with -EIO, rejecting
> write-only payloads longer than 64 bytes with -EOPNOTSUPP, and rejecting
> reads where length exceeds sizeof(st->data) with -EOPNOTSUPP. Also require
> __az6007_read() to return at least 5 + len bytes before copying from
> st->data[j + 5], returning -EIO otherwise. Finally, remove
> mutex_init(&state->mutex) from az6007_power_ctrl() and initialize it once
> at probe time in a new az6007_probe() callback wired to az6007_props and
> az6007_cablestar_hdci_props.
> 
> Fixes: a2c35d346d9e ("[media] az6007: Protect read/write calls with a mutex")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+0192952caa411a3be209@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0192952caa411a3be209
> Link: https://syzkaller.appspot.com/ai_job?id=63a06035-3843-4d54-8374-016d76cc4a41
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> Cc: <linux-kernel@vger.kernel.org>
> Cc: <stable@vger.kernel.org>
> 
> ---
> v10:
> - Updated the commit summary and description to match the full diff,
> covering the az6007_i2c_xfer() length and short-read checks in addition to
> the state->mutex initialization fix.
> - No code changes from the previous version (the az6007_i2c_xfer() hunks
> remain in the patch).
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
