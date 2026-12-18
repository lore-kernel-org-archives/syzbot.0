Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618866;
	b=i5HmMRl8SsTsalwuqRYN6koDVmVvxChM1QHxxJlVgnFNA/fPS/liwaZU0jiKg8QTx2oh
	 BHDEcTH7D4s4H52ZHrsnAnrJUEpCjFVj6ABXU1fVebsCZC2ODPO1OazEO6TWcvF0SfW+p
	 fW0OBj8PX82UbILbok9A1JEtS1dZs+GJ0r53MulBT7Vu4x0DTTAkkVSu2fctKpNEjduOf
	 dNeEdOWGY1IituHVGxntxJc5BkuY4dk+ckTMuInfXgF8xrdoUgkDo4CNuWsUZ9tyty3Pv
	 +/vxlRMSVjzBfPoMTH5xq+XL8HMd0hYdXhovyUHZ+cZv1zJUwZ96v4KyMTP8cZfQAPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QCa4oQhXH2JCq3T1vEiXwm5kA0tGSNlWUHoRCPCpC24=;
	b=14drNUIsngGO/ZMbWNir6PanNI3W+r8zrFVZQgTccaJeSxAw/E6LzgdynDjrqsYBNHmv
	 rmFojG9kbPRs3CqrVMVBhsR42WjoUxTk/JMUEZjVTp7KDp5E9L7hs70Zr8uUKOovW9oZZ
	 cxLwyjUg0NWxOIHyDfGw8IhYVP6iDcyvKv77uLaYaUsZ8RG7heFI2mOsYJA+GhpgzYppL
	 Jqa7HOHtod/1mDVc9Z4pOT+vlSb933gUw7XBOLyJZgT8X9snHvr8s64CE4LPNLbSTjNJs
	 EVdmQPQdub6D8qRehP7TPS5ZnnZmC43tkqb39q69xkJlP3xYK/dNtvXsMRecT9KW3Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rfp3BNpA;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A57606A32D
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 18:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rfp3BNpA
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ca0025c1so393793466b.0
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 10:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797618865; x=1798223665; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QCa4oQhXH2JCq3T1vEiXwm5kA0tGSNlWUHoRCPCpC24=;
        b=Rfp3BNpAEBZEZlLfgE8RWT/8ocSJ2XWLOT1Iq/Z5K/qx0dt4LstIsOObwGqhOjMTQI
         ka8LEyw5uaeQem6XPbNH3woL51DHlbPBQ6p2BSaA+n0DAEuTFkGkAxJpy1Fl1EVPoo/e
         bqKAf8ex7drTg7mFHRQ/IQzSWGhEazfpd+/LyzSC4HvKBbunCSurnXIBIBc3s7MOiQFb
         Nw/ZgTNzN4XC8TAQkVtBVk1KjhPEBa+4rYBEiNnsKXX8FiDiZvn/Pr9BjWAnVzn+HhLy
         YFc9OZSFBloALvHWYv9Xz+wPkp2Rmb2VrDB7xkumLr4DTXyjO/8bDM4pWr5+og0fkCUd
         mMLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618865; x=1798223665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCa4oQhXH2JCq3T1vEiXwm5kA0tGSNlWUHoRCPCpC24=;
        b=N0bhwGKtdqcGy83BtpsPFJdIfrdhYRJaTKnkmk0DxX71VzRqhhrvtk6g3ZvT4F56yO
         tw7yWkdAvGowhJNBrfyOJjIAhpUoI4SObrtBmQHrvvLqM95wZIUNG123/KAE4g9uBoAx
         HeOgCeF+pbEyIcSX3fHYE2Md2qn7nLi7Efjh1b/XQtZcHsLQBXy9TbQUHeumksvNzcQO
         K6yRfAFF45aHgXdDpQdNYyjjNAFh68nESkwYxFkNvErbTtIYr1SKAxENpE6IPpMTfWMm
         LO4qr9z/ock+QMxHDYQa0pSoUSAsYWSbmJYzVaCVouOz7zkeY4ZBY0VppPYZLOQbyDNY
         JLEg==
X-Forwarded-Encrypted: i=1; AL+hErH5h81ha1cyUMBiaGwNxkboFQ060yIeOoS4JYSnCk63lmKpqcXkMxkDNn/uQ/vMgoe93MC0xgE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGMALWlbKjWMUhe7GH6zpjLtD4ontijiJNPTDeNLcBheSXQTqyX
	Sv1uuQFFM2qlDyjZCGo4TVYnw6fbB+VUn2DNn1LcY+VUMCCrW5AFw8fa
X-Gm-Gg: AZFdTZc3GNHuD2eQLfYVm20DLGW8PgOFclT/ILx0lx9ZdAEqGGsduhIMPoSnCxr1lCi
	XTKanXohV2w7PuLg3Yb6Qh5/S68YbYhGJI5cDmCI78Vf1Cy4JlnSwgmJ0/QXHSSB1bQpFQZEZPc
	WWOiugEWb7DiLI6xNt7clXPL4qI3N77pzM9eJ5ULRgIEsAGdjqsXmCVgWVi9cRbZXUjrbSkpvY5
	3jJTf1huRsAZQ+7CCh7UV57+VX1zU50BMaOhGA2xM6/A9edV2yFXOF1QYbpv4GMO6ZS5J3C3QO0
	7FZENQZuH7Ll4ZG/h3NR0BI/bhOtPk4KkCLA7HzYqm33qcKYKq89Y81OI8Eossrpt4D2Y+NrCHs
	wLhm0ZYKYhwiKa3ZBu6Q111S3zF9zSukJIsAmhzJryXTRT8xV/ZeopTuceQUIeRWdI+Y6L2y31Z
	kaNHgrqWsxl/fen0i5EAx0y47emoDTYIbW5c7RLmya5VQUzG7lQX2NDsxDPEsrrUA/qqnHbQaf7
	EK0UjOJ26F1aIugjIZq8HvAEF0omw38SBvWvWy8UWW/tSb0krmpjpNvu1psDBtqeuingcOmCyUY
	8ZTvuqKCxGcfJnLGPkpDA5ftzvxiPAg8se163p1jU/AHD0nzyoNy0TSG3qIcxB49DfgkN+VatRo
	8FxDYy9B0RezI+PJOAmO1+dlN4Q==
X-Received: by 2002:a17:907:c20:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c56a36db38cmr508054666b.28.1797618864309;
        Fri, 18 Dec 2026 10:34:24 -0800 (PST)
Received: from localhost ([188.146.170.172])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901e5sm281879766b.16.2026.12.18.10.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:34:23 -0800 (PST)
Date: Fri, 18 Dec 2026 19:34:22 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v11] media: az6007: Fix mutex initialization in
 az6007_power_ctrl()
Message-ID: <fctwtpomihrz7t3oesi2q3zarmk7jku2dtznx2hneyiwf4ibg3@thg6kdfzdz7u>
References: <1d0992ee-e940-4cbb-a3af-5a42194b915b@mail.kernel.org>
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
In-Reply-To: <1d0992ee-e940-4cbb-a3af-5a42194b915b@mail.kernel.org>

Version 11 needs no code change. The combined mutex-lifetime and I2C transfer
checks are correct as one commit, but the commit message and metadata still
need correction.

Required changes:

- Commit message: Use a subject that covers both parts, for example,
  "media: az6007: fix mutex lifetime and validate I2C transfers". Update the
  changelog to describe the one-time mutex initialization and the joined-read,
  write, and single-read length and short-reply checks. In the next version
  note, say that the description and metadata changed while the code stayed
  the same.

- Metadata: Keep Fixes: a2c35d346d9e for the mutex-lifetime defect and add
  Fixes: caa1a700ed2a ("[media] az6007: Fix it to allow loading it without
  crash") for the transfer paths. Remove the email-less, non-standard
  Remove Assisted-by: trailer per upstream requirements.

Kind Regards,
BART CHRONOWSKI

On Fri, Dec 18, 2026 at 01:24:00PM +0000, syzbot wrote:
> In az6007_power_ctrl(), mutex_init(&state->mutex) is called whenever
> !state->warm. If an earlier power-on attempt fails before state->warm is
> set, retryable power control can re-enter this path while the device is
> active and reinitialize state->mutex, corrupting a live mutex wait list
> when concurrent callers such as az6007_i2c_xfer() are queued on it and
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
> Link: https://syzkaller.appspot.com/ai_job?id=b7cc6a0b-3833-44a6-9f76-4c2bd148904d
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> Cc: <linux-kernel@vger.kernel.org>
> Cc: <stable@vger.kernel.org>
> 
> ---
> v11:
> - Updated commit subject and description to cover only the mutex
> initialization fix (the az6007_i2c_xfer() changes from v1 remain in the
> diff)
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
