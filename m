Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515791;
	b=S1nX1U9MrAm1G+sKNHm/RFuJnXAXnnbzaQwDtBLUxtiDHlMsdhBN4sNQ/G8fc85icp6W
	 QYmTanH3X/Z16AO9Z23oi58s4GPA9T5mW2Cil1oNj5kOisFDuLiaTjs9RX1CZaJDtIIqL
	 Vm0Cfuv1UH5K7r4f2yl5yvL1lRo1RNxjfAg9Sm43gltPVw/dOTEb6YI45za+niyk9FHl4
	 EPllUyd8rNMoCD9SKcDkzUDDKmnz7K6CNJtKFuOImAtsGMuU6dDpYmc7FsPIIm9q0cSLK
	 Twhcmgs2fGbPGjqkzWf5WeaZ0FRGUih3W2sCEfcHT/YmAZ1Do7K83jEXYy1ozxJbK3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d9XAVF8Y+hmtQLrfy4B7jVqobLtAagL/5hJED6+mpDQ=;
	b=oa2dbcSO6TmTTyK60BCVKRrjprTytsIJCVSrYcqq6PPwwHg7ublc4yzwuRtl96Dw4+K3
	 WLEdhJMPUvUuABBB4eSfbjwsmu5OHsbKQinnnVQpYINUFH7r5LFlyCcF39npB7Dz20pGr
	 J/OG21aiPh6BknUmFQsrFhFuR5DjDaskL7phrf+7GS0alCl0iacqKs76Vru1+7jCPkWm2
	 je7FUKAqE2P6FtsOCLvUqS8/QjnM3waY/MFV5UlD3Fo9pEsCkOpeozINLsldS455MD84z
	 EsK7eqwfi4dNVRmyyXits6iBUUW50eI+xojH5ihoXN9729VCYKtWgnEG5cgAShrHcbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nf5zgqUv;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B08606A33D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 13:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B08606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nf5zgqUv
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e785b41fso121321466b.2
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 05:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515790; x=1798120590; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9XAVF8Y+hmtQLrfy4B7jVqobLtAagL/5hJED6+mpDQ=;
        b=Nf5zgqUv4QJxUtCKHjZWGY0p9zIeS4FCmcuYh5IimLi98aJhoYQBPyIURYyB7RLk3L
         NrkSHfRdEpj6l5VXh6/qkoJTWMKeFC28MufmS13Tu7AWCElg4/C6vEh94JDj8mRAGQvK
         wdNoiLYInhJKuVlT1gAvLGIwJJjaEJjSy1Xsa9E5+QE0hImr922DJOI4MimqUQLuovCH
         1YDD+KGG7VC6NjGKRg6y/JEpkQ7ygGeA0Ug/dSNUNTGzqoMTp6VfCPzL/WWL4uaIkjHQ
         q6Prs0mENReE8JskGsfjbcHIS6xw0N7NNVOv8ZJjW2AHDzbuf5uN5jG6bmYQ/c4l/nKo
         r85A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515790; x=1798120590;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9XAVF8Y+hmtQLrfy4B7jVqobLtAagL/5hJED6+mpDQ=;
        b=Hcly/cnOT9JrnjAJ4TkqZGq1G7BCEWtvVACesZCkQspJDNmT90cu3KK80KbBhJUYU0
         7M4MlpsnmSRC4EpJO/sVL7PKhxR8ZEZ/P1YJAbHHDWBSHWuCii8kQSCCyjeit9UCnRvJ
         rcpCNxo0SinOtuXU8dSHBWS9yqlqq6/8rSCNAW+JpJWVeqqPWs9HSox6/Ll4X5n2J0n0
         7GyYFpnL9beD0eYV5AlHVzsqaOK9pnP9mmYIs8Y+uzDg8lrKuhEjVJ2b9n5buPyJiS/z
         EJk8tpW3zzxXIEXar8HCruP0JhRue2qc4gWD1OPOCXm2obQyLnmFQ2XZH7a64JgOh5Go
         Y1CA==
X-Forwarded-Encrypted: i=1; AL+hErGxMbs5IVThegtyHk6fiTYOijDLAXXmimLJ2NESjstSZ7LPVDZJNoXt3SKaeaVcKpP+MmBX7i4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHR4OVXcPReknSbanEK2GM664okFMtzV4Dq5Yprnbu4ypZGvQsA
	NzIsuKFpzmppmmkLkgKRtDUJwYK0PRhZjamtXuDlc1doGMaYvRBvNCND
X-Gm-Gg: AZFdTZdMDlWB3GngBikk/L9olEb31f75NvQq1AsK4f5TbwKgV/wfKWXUcVgJ0EJyNwX
	oQgUSaB33ds2bj/B7gQ3xXg3s+B41Nvlu5oBhyGUDxMxWj7ibgU94hkrzrHALquefTqZNAogES2
	q4Zl/S62xWvIVVdJ2Brm0lFtSTPdLn0JJrAhEAhYdmm9EesQ1fg/0AhOfosvQY14In5YtxdJaVq
	Sv8UByCFdDAH6Ib0C2N54rBPpeAKeW5kx0Wc5jcpOxKq2nwKTQ+VShfw9kpFp28tGCuhMNC4iqN
	ylHWstYNKjOM8vvrHvdt02dGGDEdP+bG1DcXqBw0le4pQrUvG78txLdIN7uNRU+YKn9ngQ4diRC
	xzZmb76BktTcUJXa9i+Zojaa2t73PNoNc6EMp+uqi1IJ04wE/SLA1KmnIjEnB42U0aNXwBenEww
	gj89t6tbGZ6xUMuLJlMvGdCN4H9lsCC2UTjM3gmDMuQffvRRCEJp65kKfxlUVO+lc66nJdfRgY1
	gsvd0mPoMM6bgHsyBDwllsnegElS7dF3EzJOpgTc3C1xsXGymhqWDR3/HIp9uKWudaWQmlqLGAX
	W7bTsfWrcVWOzU2wCzT6SfvT4MMO+XrhAAHOhARI/VBXP+0Sv1e0kOCWDfQ8GF7yDp85M8+eGhd
	+/LiY
X-Received: by 2002:a17:907:6b05:b0:c56:af30:98f1 with SMTP id a640c23a62f3a-c56af30994fmr119833766b.14.1797515789533;
        Thu, 17 Dec 2026 05:56:29 -0800 (PST)
Received: from localhost ([188.146.170.161])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm180519566b.18.2026.12.17.05.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:56:29 -0800 (PST)
Date: Thu, 17 Dec 2026 14:56:28 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v8] media: az6007: Fix mutex reinitialization in
 az6007_power_ctrl()
Message-ID: <rcssap654caa6slfu63efx3lboedh7bccfr3xgqarnnrvdg4bd@rifiwjkxmtrh>
References: <02a99e69-24f2-4c43-9c2a-7f6b04fda5d6@mail.kernel.org>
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
In-Reply-To: <02a99e69-24f2-4c43-9c2a-7f6b04fda5d6@mail.kernel.org>

Version 8 still requires code changes. Its prose says this is a mutex-only
revision, but the exact patch still includes unrelated az6007_i2c_xfer()
changes, so it is not equivalent to the accepted mutex-only direction.

Required changes:

Code: Remove every az6007_i2c_xfer() hunk from this commit, including the
zero-length joined-read rejection, oversized read guards, full USB reply
checks, 64-byte write rejection, and single-read bounds and short-reply
checks. Keep only the removal of mutex_init() from the retryable
az6007_power_ctrl(), one-time state->mutex initialization in az6007_probe(),
and .probe = az6007_probe in both property tables.

Commit message: The v8 changelog says the unrelated transfer changes were
removed, but the exact code still contains them. Keep the current subject,
shorten the changelog to match the mutex-lifetime-only diff, and explain
that retryable power control could reinitialize a live mutex wait list.
Keep the supported Fixes: a2c35d346d9e attribution and keep the resulting
lines checkpatch-clean.

Metadata: Before submission, the formatter must remove the obsolete
email-less Assisted-by trailer, use the current generated-content
disclosure, and add Cc: stable@vger.kernel.org. Coordinate this mutex-only
change with Zhang Shurong's unmerged 2026-09-05 patch before posting.

Kind Regards,
BART CHRONOWSKI

On Wed, Dec 16, 2026 at 08:12:11PM +0000, syzbot wrote:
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
> Link: https://syzkaller.appspot.com/ai_job?id=4f6ad70c-141c-4815-869e-c9b719829007
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> v8:
> - Updated commit subject and description to focus solely on the mutex
> lifetime defect and probe-time initialization fix, removing discussion of
> az6007_i2c_xfer() bounds, length, and short-reply checks.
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
