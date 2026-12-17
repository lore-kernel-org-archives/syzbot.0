Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537256;
	b=BySPY+1XXxe5NU+EJFtwD2dRrvMoy5bkZgJYkWEOw/UT19ZYRY6ofZTd6M4r4sCcUVTR
	 XVjEKyD6a6SAeFWvfgc8eyCKmRfrcvJwPhJoruKl2XYyodT8pC4hcz/tdNItaarl064KN
	 griHgG7l3B8KidESM+VxQqACu1kV5twzbGucrHUiEPoUMc4zcUK7KbvGhfP290J63owdq
	 NP4HVyaDZVW11rb5GukK2AERi1DxCDYILmGJb01xwKR/f1XN9sGD67Nj6i6sIXw2OANV5
	 7QpbBqX8sqb2mSfjuvbIlvlfX0dySbAv1fy3ntRJSYOJdSt/9kYBg/HyOxQ0ojuhcIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PNgSE9TfJpDwsZR3e+1DcSh6fbau4vJYSOC7T+uVulg=;
	b=CAZzLwqRD/LKkk6xDT/7EJ8NE7Y7U4doFyg9bMi/upvbO2qFkBmJiHlut31NB/LTYtMI
	 fxaiJ+8X2HHd2x1XPv0zez9GK9zcLAU73WyhVQ0pTJI5/W8wPHlb5osv7m6pdbN2Ex5Q5
	 vvSpiIUmdOiDHUnCSStzTMMXT0V6wz+Xcw4XNW7n8mcJzuJIWomIwK7LG3DaFOs4PndOp
	 pE+A1yOmGihlgiN9wkfUKIpncwnb8WEMl4n0YsxnEeJ3xw7Z+hdhk6WsseMNfTCilzdNH
	 +XF99sN5ejAr41RpcuE4xIl8wwPADDCwIKqNfCaILbS1jlK0H01qFDvyIZkmVjh17fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LC4/KwDU";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CD3606A323
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 19:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CD3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LC4/KwDU
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c567956a12fso212263666b.2
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 11:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537255; x=1798142055; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PNgSE9TfJpDwsZR3e+1DcSh6fbau4vJYSOC7T+uVulg=;
        b=LC4/KwDUYzr8ZPV2j6uB6n4BYmGPyIAYFaVSLArhyGUpug+EnWRGhlkM2Ae6JiiL3S
         Bnbp4bkoBK97OEftRuRbXxlJQ5Y0eqxs9nNEPzo3j1wlOzuTQ1bZFuUpHPwIwumAggrN
         bHkf4fRKQPXQ870z2NvACa0QbQXEF6x+mKdyLgfnAiPI6anEAG0GqRF27DuK065qGI6g
         Bo9Tz1nI6+6aKXbPQny4vz6IA3LhsG0goOMWbSFivEZQnm5dZma5UAR2IvOdugK43sWs
         IjIqQ2kGuziBMl2WeykN4W9CaMJJMDAInhTb6xuqqxmp+LJc7RuS4l6eF2+F9kW+S+l2
         w1YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537255; x=1798142055;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNgSE9TfJpDwsZR3e+1DcSh6fbau4vJYSOC7T+uVulg=;
        b=hb1gDHsWHakKbe0yrC4brG82dv6zUE2d0QCAjCxPgbXnE+VI/M8aGgfcCB3xqsmxWr
         +xwLhICauSUBUBsj6mjtxS22l655SfWmHVKY/nO/XKmyBXaQeCj+ft+oTmlKafU4py7N
         jSdTwei5xGdHinMLbKDYTyFUdWjz0NHO90gNcbWbXFseg2HMjU76GbG8jlZZOxDCUnEF
         rFGZwz+AobwxLxaLBDO7+r1kBmlW4+PCGtaP2JKY2zC76tYIaKCSR1O5WlP39zLiTaVd
         IjwPuxdVPS9Gd3zEgaSA0baqomd8f715CZfCV3li3uvWWu1H2SNzoBtv5c5DLdUlMH6q
         5d8w==
X-Forwarded-Encrypted: i=1; AL+hErHt5lGtDJE91k1FJg2n6UGgHjVMx+2z/0XwpnzP/ZJ4UjE/hfNHArMoIUmuSS43mtqfDy2m+Es=@lists.linux.dev
X-Gm-Message-State: AB4q+uGF97VNtBfotFucQnTaDKcTaijbDO6PqZgrrVAQF8yyoZKDCcK5
	LOaNcj3EBKDq/SobbUIwDtbJC73NVsnhzT2wAVdzjJm52W60YEdCo94s
X-Gm-Gg: AZFdTZeIXDw69QJgnJ28DDtMexbV2TpkzlrhcWBtVOWMs+grmUStr1mjn3Cq7XkSr7T
	kbmjK+0LVbgX++X0clCwb6OE2JCq/VopPK07jKfTn1bO2OVkiNyds39sDcZtYN+3mxV8l9IgTNE
	zaiS/PAgwfUUsLAE7CDL0mKLJZ9yPCK023xZ4kGFm49ygjA3CjLqfIRT+pAQa6bD0oPBq2+MPU+
	YmHsXfd1qXQq5CXGVI6o+1hpDZOy9Pj1S9xTaVY2+ScigzkaX2j3Br9GOZLTrS7WDOgouJ6ZZyY
	rN5t/b5eL67ruLTmnkOA9UYx3v6C5OIGFfYYAvqnnMCn02E6ZV3MQHlHHo1i4CNWFa3df4peBsK
	cFoI6I1BZQqhNK09aBlJ7XHUeO5pYfT+1AjhQOP4SK4XoiBmqP/+L21PveEHhVuEt1XaWKW3C5r
	ynIC93yPFMDhpUf5f3a+dJEfSYaHySJurYI7BibU/kGXPe87qHkfYwlh+EXnBDk3rrhe85Yo9G0
	VYKD238WoGq8+L+Dp/z/zVt2f3yK970dHWUbxE+jRpezrMV2tUouXLFYnxaZHUHDkyFN2XASsZ3
	y3K0GkpJEyGgu8xu5uP+oj742UlkDy/ooLLQXkf/uyQ5KAAJxQdodVizv2bYhb1zjvukyxDFUui
	jZL++
X-Received: by 2002:a17:907:3f0f:b0:c50:5005:8ed0 with SMTP id a640c23a62f3a-c56a356a4e3mr214170466b.13.1797537254556;
        Thu, 17 Dec 2026 11:54:14 -0800 (PST)
Received: from localhost ([188.146.170.172])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe4dsm208205666b.15.2026.12.17.11.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:54:14 -0800 (PST)
Date: Thu, 17 Dec 2026 20:54:13 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v9] media: az6007: Fix mutex reinitialization in
 az6007_power_ctrl()
Message-ID: <levrqfcta3bj2rjhefeqo4csbxdz3q7giaen475rtbsrrcuswv@obzimty4py6f>
References: <183a658c-97c2-47a5-bda2-1bd2595afe47@mail.kernel.org>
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
In-Reply-To: <183a658c-97c2-47a5-bda2-1bd2595afe47@mail.kernel.org>

Version 9 still needs code changes. Its mutex-lifetime change has the right
shape, but the patch still includes unrelated az6007_i2c_xfer() hardening,
so the complete patch is not ready in this form.

Required changes:

Code: Remove every az6007_i2c_xfer() hunk from v9, including the
zero-length joined-read rejection, read-size guards, full-reply checks,
64-byte write guard, and single-read bounds and short-reply checks. Keep
only the removal of mutex_init() from retryable az6007_power_ctrl(),
one-time state->mutex initialization in az6007_probe(), and
.probe = az6007_probe in both property tables. Put the bounds and
short-transfer hardening in a separate patch with its own rationale and
version history.

Commit message: After those hunks are removed, keep the short explanation
that retryable power control can reinitialize a live mutex wait list, and
make the description match the mutex-only diff. Update the version note to
record the actual removal; do not describe the current mixed-scope v9 as
mutex-only. Keep the supported Fixes: a2c35d346d9e identity.

Metadata: Remove the email-less, non-standard Assisted-by line, or replace
it only with valid upstream-form attribution. Add the generated-content
disclosure required by current kernel guidance, add Cc:
stable@vger.kernel.org to the commit trailers and submission recipients,
and coordinate with Zhang Shurong's unmerged 2026-09-05 mutex-only patch.
Keep the existing valid recipients.

Kind Regards,
BART CHRONOWSKI

On Thu, Dec 17, 2026 at 03:56:59PM +0000, syzbot wrote:
> az6007_power_ctrl() calls mutex_init(&state->mutex) whenever !state->warm.
> If an earlier power-on attempt fails before state->warm is set, retryable
> power control can re-enter this path while the device is active and
> reinitialize state->mutex, corrupting a live mutex wait list when
> concurrent callers such as az6007_i2c_xfer() are queued on it and
> triggering a DEBUG_LOCKS_WARN_ON() warning in the mutex lock path.
> 
> Remove mutex_init(&state->mutex) from az6007_power_ctrl() and initialize it
> once at probe time in a new az6007_probe() callback wired to az6007_props
> and az6007_cablestar_hdci_props.
> 
> Fixes: a2c35d346d9e ("[media] az6007: Protect read/write calls with a mutex")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+0192952caa411a3be209@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0192952caa411a3be209
> Link: https://syzkaller.appspot.com/ai_job?id=079050bd-2154-41be-9af0-f64529207c4d
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> v9:
> - Shortened commit message to focus on the mutex lifetime fix and clarify
> how retryable power control can reinitialize a live mutex wait list.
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
