Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825840;
	b=h2/7fLpx8r6FLqvNsQ7krW12OLHJKYLpGt5shHE4Yo/WepzBDoNGg6mlqp2MOH90g9FD
	 G0rnMqNFiTGonk4KmG67xUDEx65iJjWOwmYSC0wJ8AXPMcIK6VgV+D364hpa1lllcMiil
	 QDRfUq1gcgly3jOHKQKNh5w9NF59fwyIqPg2IdbiYemXx+2xbuVatluWgvOEYq6Rhnfl6
	 VVwRYtIoI4ZppguAmN9ESHWAU/e6Fu29evNNg7NQmDHteTfnu/vZVqJ4b8nSOA2NMql69
	 gc1ADbHB+tALnYvwVDzAUP4ifnMmkN26+fCZY6GF1GL3XsSr68QJBMFvN1+HAmo5zgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=erN38llJgRoTJzhoqXfIqGVhtyiNuqDfnVuTmh/xNFs=;
	b=Ms6HJn8Dk3g/Rmo2FXccjpZgLe3LLH6QePB/ktXc7qlWJGsKUCSaDZKBK+PpyTg2oywR
	 m9rMbjXXRjOVGYHq80o/JkqewYxlAHzxXAWoruEPBt8/ZibrikfkSrDjlp3o3yNIX+Bqn
	 AqK4wZDS9oxlLG/TMvx+jsNRnp33EEptW6Nv1FMYt0By0Bf6pIj0mo2g981QJfq6o4Myv
	 5GGDaQ3T6nWCzOWzfzByMjPetEDbRw5KuHqZMa8IN4iAJ8mUfjTcPvhM7NG5ITx6GQoOg
	 Hrh9v9obv7PMIJKbY0zh/fmMsrIzbjPrz18+ivigfDv02xXmvnC1nZXzRdaq8AsIx/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0O9qDJO;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EB4606A32D
	for <syzbot@lists.linux.dev>; Wed,  9 Dec 2026 14:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04EB4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0O9qDJO
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5272b99fabso123776166b.2
        for <syzbot@lists.linux.dev>; Wed, 09 Dec 2026 06:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825838; x=1797430638; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erN38llJgRoTJzhoqXfIqGVhtyiNuqDfnVuTmh/xNFs=;
        b=L0O9qDJOZn3kRwGFUtq9Uu/JhZoPsIJGvGJ6uLSJIkjJC9Hbu2INz8mjYlLOXCNznn
         z5JCwjU9fFqUNQRmIVrHKxa+vnz+5ISngxUUkn25vRjzGc7a7OxsesJLb6vCnUUwLhQ9
         BWGxkc/S51YoZwSlrc5wIlUzPog4hSMoCs6SRh03iX6YysIhH98Iic6ZLtwY2rQofq3R
         V9WSpGfOobciiVoAl85g6rsmxAmFXZxPlQ06IvaTKH0+A5xMxAdq9xLyOT3W3zxy4S1H
         GLTIq8A5jbjKSuv/d0BhqTXbXg0e03iTBF+9qM9f2+R/A50ReominPoMEbvdBIKi+KQB
         nWiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825838; x=1797430638;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erN38llJgRoTJzhoqXfIqGVhtyiNuqDfnVuTmh/xNFs=;
        b=qLFxOLApz1NBmVbKISDqO8MOpvipfgIlvnRxvSOsMrqMe2t3tacBoDdH9pTwbJC4yt
         tnNJJLLgIcTdOULDanpLk/nCo+TpLOdjo8Fai5eLyvONAt+K1Vo6ESidVobgThcr42ep
         JTSVLxoMndj1cjd2q1iK/NoeF8vR8Nr0JctMzfwP6WTs5vLqcBU4uJe6ZpXCWGJdFUO5
         vb2CDeSdwdynFlWzBbkCjizm4SENdxDQjU0GYc85S0m/sCMnpAzZI5bSOggwRaA9WhZk
         abXT+eD1fsBWisCRNcraL+LZWZ/JyHlwj29gI4zIFmx7hKaPLbD4dRB/puI9uNve6YKT
         R9gg==
X-Forwarded-Encrypted: i=1; AL+hErGGxZ2m6nEiVP6MeVqOM6LL4NadzwTue5zy/pmbRd1j/nMZ9rjvNgp2LxzA7+VMrtFNReigOUc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHAYqlhriZPF6zRoD0n9ljxzbiHxzjJkb+MSE/yNQhQSG0j/i1z
	GTzB60VdcTMG94wHJKWkMuG2x/fEANStwXjfL0qD7cG3BHKOmZ9TW0+z
X-Gm-Gg: AZFdTZfrWXwxImWB85UufAFoLY5M3URYzVjGu3/TfLt/KL7ZUg0ZOlJVQBiQ4MwZpZ9
	SAop9XZDMAohsAuzU6N/Q3rk6PFWkD114x+XJgY9AzwTJq/NqZQKFAcZsALw1RxPNPOods1rdjJ
	Dlc+km5Bj9lQkkTksHE+l/MBJyQ6Jbleu61hQjcHLZ6S7twkMgVBZ/X8loHc7NvhS7d3dhN1nEA
	M8NKuXGdo2yhnTZVFOUXjK0I1/x4/GGxKY+Czl/5H8JdFHkccvPv2nzCvMXdU6o+E5CrK769WRh
	0524jwHHmt8sssFknnYY6BjFTU6IG8AzCkluMQBH9NZeGHttogfizUPOpwgQGLNt/MA2CC2/77i
	9xtF7ZYY5uvTzV39O4NeUNdCiIyUPsAP6JJT9pPwIN2BYpFVdu6zM3tvoRINlwbi19kHjgb7Fuc
	Spn4cAY9aZYBbPWvWmnEu7woZXUfHRfLWjOUbr8v/udjAxqmmCM5hsztYHAa0x+BvxNrhVRu3vc
	XcIgoKWSjTd/YxiFo8S0aaDRFv6lYVUrXG7e4Hv/8+VSj//KDOPA2/bj4iTchKQpzZD3pZTLtvP
	A7MDxMNJByGG6b4P4Zzwer/JLTb5Jp4DEvAjkKSWJMVQ/mqF6unmD6WsYQ==
X-Received: by 2002:a17:907:3ea0:b0:c55:8b99:e616 with SMTP id a640c23a62f3a-c55961dd838mr205207666b.37.1796825837896;
        Wed, 09 Dec 2026 06:17:17 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm83914966b.52.2026.12.09.06.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:17:17 -0800 (PST)
Date: Wed, 9 Dec 2026 15:17:16 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v6] media: az6007: Fix mutex reinitialization in
 az6007_power_ctrl()
Message-ID: <i3esvbh47444aues4gq66efbsmxylenjc3k5wpelxv2dqsfl7o@ei5fjrpi23lr>
References: <2fd6f04f-1ab5-420b-9e52-2112330e14d8@mail.kernel.org>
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
In-Reply-To: <2fd6f04f-1ab5-420b-9e52-2112330e14d8@mail.kernel.org>

Version 6 gets the mutex lifetime change right: az6007_probe() now initializes
state->mutex once for both property tables, and az6007_power_ctrl() no longer
reinitializes it. It still includes independent transfer changes that belong
in a separate patch.

Required changes:
- Code: Keep only the mutex-lifetime changes: initialize state->mutex in
  az6007_probe(), bind that callback to both property tables, and remove
  mutex_init() from az6007_power_ctrl(). Return every other __az6007_write()
  and az6007_i2c_xfer() hunk to the base behavior, including the empty and
  oversized read checks, full-reply checks, early 64-byte write rejection,
  and debug-dump ordering. Put the bounds hardening in a separate patch with
  its own complete description and introducing history.

Kind Regards,
BART CHRONOWSKI

On Fri, Dec 04, 2026 at 04:58:07PM +0000, syzbot wrote:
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
> Link: https://syzkaller.appspot.com/ai_job?id=590878a5-923b-4b5f-9d92-ef4caae7cacb
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> v6:
> - Removed error-log rate-limiting infrastructure and dev_* logging
> conversions, leaving az6007_probe() to only initialize state->mutex.
> - Narrowed the commit subject and description to focus solely on the mutex
> lifetime fix and noted the historical trace of mutex_init() resetting the
> live waiter list before the list_del warning.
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
> index 65ef045b7..129169b1b 100644
> --- a/drivers/media/usb/dvb-usb-v2/az6007.c
> +++ b/drivers/media/usb/dvb-usb-v2/az6007.c
> @@ -143,6 +143,12 @@ static int __az6007_write(struct usb_device *udev, u8 req, u16 value,
>  {
>  	int ret;
>  
> +	if (blen > 64) {
> +		pr_err("az6007: tried to write %d bytes, but I2C max size is 64 bytes\n",
> +		       blen);
> +		return -EOPNOTSUPP;
> +	}
> +
>  	if (az6007_xfer_debug) {
>  		printk(KERN_DEBUG "az6007: OUT req: %02x, value: %04x, index: %04x\n",
>  		       req, value, index);
> @@ -150,12 +156,6 @@ static int __az6007_write(struct usb_device *udev, u8 req, u16 value,
>  				     DUMP_PREFIX_NONE, b, blen);
>  	}
>  
> -	if (blen > 64) {
> -		pr_err("az6007: tried to write %d bytes, but I2C max size is 64 bytes\n",
> -		       blen);
> -		return -EOPNOTSUPP;
> -	}
> -
>  	ret = usb_control_msg(udev,
>  			      usb_sndctrlpipe(udev, 0),
>  			      req,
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
> 
> See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
